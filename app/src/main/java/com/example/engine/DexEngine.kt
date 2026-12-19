package com.example.engine

import java.nio.ByteBuffer
import java.nio.ByteOrder
import java.nio.charset.StandardCharsets
import java.security.MessageDigest
import java.util.Base64
import java.util.zip.Adler32

data class DexHeaderInfo(
    val version: String,
    val checksumHex: String,
    val computedChecksumHex: String,
    val sha1Hex: String,
    val fileSize: Int,
    val stringIdsSize: Int,
    val typeIdsSize: Int,
    val protoIdsSize: Int,
    val fieldIdsSize: Int,
    val methodIdsSize: Int,
    val classDefsSize: Int
)

data class DexParseResult(
    val header: DexHeaderInfo,
    val strings: List<String>,
    val classDescriptors: List<String>
)

object DexEngine {
    fun parse(bytes: ByteArray): DexParseResult {
        if (bytes.size < 112) throw IllegalArgumentException("File too small to be a DEX file.")
        val magic = String(bytes, 0, 4, StandardCharsets.US_ASCII)
        if (magic != "dex\n") {
            throw IllegalArgumentException("Not a valid DEX file (expected 'dex\\n' header).")
        }
        val version = String(bytes, 4, 3, StandardCharsets.US_ASCII)
        val buf = ByteBuffer.wrap(bytes).order(ByteOrder.LITTLE_ENDIAN)
        buf.position(8)
        val checksum = buf.int
        val sha1 = ByteArray(20)
        buf.get(sha1)
        val fileSize = buf.int
        buf.int // headerSize
        buf.int // endianTag
        buf.int // linkSize
        buf.int // linkOff
        buf.int // mapOff
        val stringIdsSize = buf.int
        val stringIdsOff = buf.int
        val typeIdsSize = buf.int
        val typeIdsOff = buf.int
        val protoIdsSize = buf.int
        buf.int // protoIdsOff
        val fieldIdsSize = buf.int
        buf.int // fieldIdsOff
        val methodIdsSize = buf.int
        buf.int // methodIdsOff
        val classDefsSize = buf.int
        val classDefsOff = buf.int

        val adler = Adler32()
        adler.update(bytes, 12, bytes.size - 12)
        val computedChecksum = adler.value.toInt()

        val strings = readStrings(bytes, stringIdsSize, stringIdsOff)
        val classes = readClassDescriptors(bytes, typeIdsSize, typeIdsOff, classDefsSize, classDefsOff, strings)

        return DexParseResult(
            header = DexHeaderInfo(
                version = version,
                checksumHex = "0x${Integer.toHexString(checksum).uppercase()}",
                computedChecksumHex = "0x${Integer.toHexString(computedChecksum).uppercase()}",
                sha1Hex = sha1.joinToString("") { "%02x".format(it) },
                fileSize = fileSize,
                stringIdsSize = stringIdsSize,
                typeIdsSize = typeIdsSize,
                protoIdsSize = protoIdsSize,
                fieldIdsSize = fieldIdsSize,
                methodIdsSize = methodIdsSize,
                classDefsSize = classDefsSize
            ),
            strings = strings,
            classDescriptors = classes
        )
    }

    private fun readStrings(bytes: ByteArray, count: Int, offset: Int): List<String> {
        if (offset <= 0 || offset >= bytes.size) return emptyList()
        val buf = ByteBuffer.wrap(bytes).order(ByteOrder.LITTLE_ENDIAN)
        val maxRead = minOf(count, 6000)
        val result = ArrayList<String>(maxRead)
        for (i in 0 until maxRead) {
            val idPos = offset + i * 4
            if (idPos + 4 > bytes.size) break
            buf.position(idPos)
            val dataOff = buf.int
            if (dataOff < 0 || dataOff >= bytes.size) {
                result.add("")
                continue
            }
            result.add(readMutf8(bytes, dataOff))
        }
        return result
    }

    private fun readClassDescriptors(
        bytes: ByteArray,
        typeIdsSize: Int,
        typeIdsOff: Int,
        classDefsSize: Int,
        classDefsOff: Int,
        strings: List<String>
    ): List<String> {
        if (typeIdsOff <= 0 || classDefsOff <= 0) return emptyList()
        val buf = ByteBuffer.wrap(bytes).order(ByteOrder.LITTLE_ENDIAN)
        val maxClasses = minOf(classDefsSize, 3000)
        val result = ArrayList<String>(maxClasses)
        for (i in 0 until maxClasses) {
            val defPos = classDefsOff + i * 32
            if (defPos + 4 > bytes.size) break
            buf.position(defPos)
            val typeIdx = buf.int
            if (typeIdx !in 0 until typeIdsSize) continue
            val typePos = typeIdsOff + typeIdx * 4
            if (typePos + 4 > bytes.size) continue
            buf.position(typePos)
            val strIdx = buf.int
            val desc = strings.getOrNull(strIdx) ?: continue
            result.add(desc)
        }
        return result
    }

    private fun readMutf8(bytes: ByteArray, start: Int): String {
        var pos = start
        // skip ULEB128 utf16 size
        while (pos < bytes.size) {
            val b = bytes[pos++].toInt() and 0xFF
            if ((b and 0x80) == 0) break
        }
        val end = run {
            var p = pos
            while (p < bytes.size && bytes[p] != 0.toByte() && p - pos < 4096) p++
            p
        }
        return String(bytes, pos, maxOf(0, end - pos), StandardCharsets.UTF_8)
    }

    fun obfuscateStringXorBase64(plain: String, key: String): String {
        val keyBytes = key.ifEmpty { "ApkEditor" }.toByteArray(StandardCharsets.UTF_8)
        val input = plain.toByteArray(StandardCharsets.UTF_8)
        val out = ByteArray(input.size) { idx ->
            (input[idx].toInt() xor keyBytes[idx % keyBytes.size].toInt()).toByte()
        }
        return Base64.getEncoder().encodeToString(out)
    }

    fun deobfuscateStringXorBase64(encoded: String, key: String): String {
        val keyBytes = key.ifEmpty { "ApkEditor" }.toByteArray(StandardCharsets.UTF_8)
        val raw = Base64.getDecoder().decode(encoded.trim())
        val out = ByteArray(raw.size) { idx ->
            (raw[idx].toInt() xor keyBytes[idx % keyBytes.size].toInt()).toByte()
        }
        return String(out, StandardCharsets.UTF_8)
    }

    fun recalculateChecksums(dexBytes: ByteArray): ByteArray {
        val copy = dexBytes.copyOf()
        if (copy.size < 112) return copy
        val sha1 = MessageDigest.getInstance("SHA-1").digest(copy.copyOfRange(32, copy.size))
        System.arraycopy(sha1, 0, copy, 12, 20)
        val adler = Adler32()
        adler.update(copy, 12, copy.size - 12)
        val cs = adler.value.toInt()
        ByteBuffer.wrap(copy).order(ByteOrder.LITTLE_ENDIAN).putInt(8, cs)
        return copy
    }
}
