package com.example.engine

import java.io.ByteArrayOutputStream
import java.nio.ByteBuffer
import java.nio.ByteOrder
import java.nio.charset.StandardCharsets

data class ArscStringEntry(
    val index: Int,
    val value: String
)

data class ArscResourceEntry(
    val resourceId: Int,
    val typeName: String,
    val keyName: String,
    val config: String,
    val valuePreview: String
)

data class ArscParseResult(
    val packageName: String,
    val packageId: Int,
    val isUtf8: Boolean,
    val globalStrings: List<ArscStringEntry>,
    val resources: List<ArscResourceEntry>,
    val rawBytes: ByteArray
)

object ArscEngine {
    private const val CHUNK_TABLE = 0x0002
    private const val CHUNK_STRING_POOL = 0x0001
    private const val CHUNK_PACKAGE = 0x0200
    private const val CHUNK_TYPE = 0x0201
    private const val CHUNK_TYPE_SPEC = 0x0202

    fun parse(bytes: ByteArray): ArscParseResult {
        if (bytes.size < 12) throw IllegalArgumentException("File too small to be resources.arsc")
        val buf = ByteBuffer.wrap(bytes).order(ByteOrder.LITTLE_ENDIAN)
        val tableType = buf.short.toInt() and 0xFFFF
        val tableHeaderSize = buf.short.toInt() and 0xFFFF
        val tableSize = buf.int
        val packageCount = buf.int
        if (tableType != CHUNK_TABLE) {
            throw IllegalArgumentException("Not a valid resources.arsc table (type=0x${tableType.toString(16)}).")
        }

        buf.position(tableHeaderSize)
        var globalStrings: List<String> = emptyList()
        var isUtf8 = true
        var pkgName = ""
        var pkgId = 0x7f
        val resources = mutableListOf<ArscResourceEntry>()

        val limit = minOf(tableSize, bytes.size)
        while (buf.position() + 8 <= limit) {
            val chunkStart = buf.position()
            val type = buf.short.toInt() and 0xFFFF
            val headerSize = buf.short.toInt() and 0xFFFF
            val chunkSize = buf.int
            if (chunkSize < 8 || chunkStart + chunkSize > bytes.size) break

            when (type) {
                CHUNK_STRING_POOL -> {
                    val flagsBuf = ByteBuffer.wrap(bytes).order(ByteOrder.LITTLE_ENDIAN)
                    flagsBuf.position(chunkStart + 16)
                    val flags = flagsBuf.int
                    isUtf8 = (flags and (1 shl 8)) != 0
                    globalStrings = AxmlEngine.readStringPool(bytes, chunkStart)
                }
                CHUNK_PACKAGE -> {
                    if (chunkStart + headerSize <= bytes.size) {
                        val pBuf = ByteBuffer.wrap(bytes).order(ByteOrder.LITTLE_ENDIAN)
                        pBuf.position(chunkStart + 8)
                        pkgId = pBuf.int
                        val nameBytes = ByteArray(256)
                        pBuf.get(nameBytes)
                        pkgName = String(nameBytes, StandardCharsets.UTF_16LE)
                            .substringBefore('\u0000')
                        val typeStringsRel = pBuf.int
                        pBuf.int // lastPublicType
                        val keyStringsRel = pBuf.int
                        pBuf.int // lastPublicKey

                        val typeStrings = if (typeStringsRel > 0 && chunkStart + typeStringsRel < chunkStart + chunkSize) {
                            AxmlEngine.readStringPool(bytes, chunkStart + typeStringsRel)
                        } else emptyList()
                        val keyStrings = if (keyStringsRel > 0 && chunkStart + keyStringsRel < chunkStart + chunkSize) {
                            AxmlEngine.readStringPool(bytes, chunkStart + keyStringsRel)
                        } else emptyList()

                        parsePackageChildren(
                            bytes = bytes,
                            pkgStart = chunkStart,
                            pkgEnd = chunkStart + chunkSize,
                            startOffset = chunkStart + headerSize,
                            pkgId = pkgId,
                            typeStrings = typeStrings,
                            keyStrings = keyStrings,
                            globalStrings = globalStrings,
                            out = resources
                        )
                    }
                }
            }
            buf.position(chunkStart + chunkSize)
        }

        val indexedStrings = globalStrings.mapIndexed { idx, value -> ArscStringEntry(idx, value) }
        return ArscParseResult(
            packageName = pkgName.ifBlank { "Package #$packageCount" },
            packageId = pkgId,
            isUtf8 = isUtf8,
            globalStrings = indexedStrings,
            resources = resources,
            rawBytes = bytes
        )
    }

    private fun parsePackageChildren(
        bytes: ByteArray,
        pkgStart: Int,
        pkgEnd: Int,
        startOffset: Int,
        pkgId: Int,
        typeStrings: List<String>,
        keyStrings: List<String>,
        globalStrings: List<String>,
        out: MutableList<ArscResourceEntry>
    ) {
        val buf = ByteBuffer.wrap(bytes).order(ByteOrder.LITTLE_ENDIAN)
        buf.position(startOffset)
        while (buf.position() + 8 <= pkgEnd) {
            val cStart = buf.position()
            val cType = buf.short.toInt() and 0xFFFF
            val cHeader = buf.short.toInt() and 0xFFFF
            val cSize = buf.int
            if (cSize < 8 || cStart + cSize > pkgEnd) break

            if (cType == CHUNK_TYPE && cStart + cHeader <= pkgEnd && out.size < 4000) {
                buf.position(cStart + 8)
                val typeId = buf.get().toInt() and 0xFF
                buf.get() // res0
                buf.short // res1
                val entryCount = buf.int
                val entriesStart = buf.int
                val configSize = if (cHeader >= 24) buf.int else 0
                val configDesc = parseSimpleConfig(bytes, cStart + 20, configSize)
                val typeName = typeStrings.getOrNull(typeId - 1) ?: "type_$typeId"

                val offsetsPos = cStart + cHeader
                val dataBase = cStart + entriesStart
                for (entryIdx in 0 until minOf(entryCount, 800)) {
                    val offPos = offsetsPos + entryIdx * 4
                    if (offPos + 4 > cStart + cSize) break
                    buf.position(offPos)
                    val relOff = buf.int
                    if (relOff == -1) continue
                    val entryPos = dataBase + relOff
                    if (entryPos + 8 > cStart + cSize) continue

                    buf.position(entryPos)
                    val entrySize = buf.short.toInt() and 0xFFFF
                    val entryFlags = buf.short.toInt() and 0xFFFF
                    val keyIdx = buf.int
                    val keyName = keyStrings.getOrNull(keyIdx) ?: "key_$keyIdx"
                    val resId = (pkgId shl 24) or (typeId shl 16) or entryIdx

                    val preview = if ((entryFlags and 0x0001) != 0) {
                        "Bag / Complex ($entryFlags)"
                    } else if (entryPos + entrySize + 8 <= cStart + cSize) {
                        buf.position(entryPos + entrySize)
                        val valSize = buf.short.toInt() and 0xFFFF
                        buf.get() // res0
                        val valType = buf.get().toInt() and 0xFF
                        val valData = buf.int
                        formatValue(valType, valData, valSize, globalStrings)
                    } else {
                        "—"
                    }

                    out.add(
                        ArscResourceEntry(
                            resourceId = resId,
                            typeName = typeName,
                            keyName = keyName,
                            config = configDesc,
                            valuePreview = preview
                        )
                    )
                }
            }
            buf.position(cStart + cSize)
        }
    }

    private fun parseSimpleConfig(bytes: ByteArray, pos: Int, configSize: Int): String {
        if (configSize < 16 || pos + 16 > bytes.size) return "default"
        val mcc = (bytes[pos + 4].toInt() and 0xFF) or ((bytes[pos + 5].toInt() and 0xFF) shl 8)
        val mnc = (bytes[pos + 6].toInt() and 0xFF) or ((bytes[pos + 7].toInt() and 0xFF) shl 8)
        val lang = charArrayOf(bytes[pos + 8].toInt().toChar(), bytes[pos + 9].toInt().toChar())
            .filter { it in 'a'..'z' }.joinToString("")
        val country = charArrayOf(bytes[pos + 10].toInt().toChar(), bytes[pos + 11].toInt().toChar())
            .filter { it in 'A'..'Z' }.joinToString("")
        val parts = buildList {
            if (mcc != 0) add("mcc$mcc")
            if (mnc != 0) add("mnc$mnc")
            if (lang.isNotEmpty()) add(if (country.isNotEmpty()) "$lang-r$country" else lang)
        }
        return if (parts.isEmpty()) "default" else parts.joinToString("-")
    }

    private fun formatValue(valType: Int, data: Int, valSize: Int, strings: List<String>): String {
        if (valSize < 8) return "0x${Integer.toHexString(data)}"
        return when (valType) {
            0x03 -> strings.getOrNull(data) ?: "@str/$data"
            0x01 -> "@0x${Integer.toHexString(data)}"
            0x10 -> data.toString()
            0x11 -> "0x${Integer.toHexString(data)}"
            0x12 -> if (data != 0) "true" else "false"
            in 0x1c..0x1f -> String.format("#%08X", data)
            else -> "type=0x${valType.toString(16)} data=0x${Integer.toHexString(data)}"
        }
    }

    /**
     * Rebuilds the global string pool in resources.arsc with edited string entries
     * while preserving styles (if zero) and updating chunk & table sizes accurately.
     */
    fun rebuildWithEditedStrings(
        originalBytes: ByteArray,
        updatedStrings: List<String>
    ): ByteArray {
        val buf = ByteBuffer.wrap(originalBytes).order(ByteOrder.LITTLE_ENDIAN)
        val tableType = buf.short.toInt() and 0xFFFF
        val tableHeaderSize = buf.short.toInt() and 0xFFFF
        buf.int // old tableSize
        val packageCount = buf.int
        if (tableType != CHUNK_TABLE) {
            throw IllegalArgumentException("Invalid resources.arsc")
        }

        buf.position(tableHeaderSize)
        val poolStart = buf.position()
        val poolType = buf.short.toInt() and 0xFFFF
        val poolHeaderSize = buf.short.toInt() and 0xFFFF
        val oldPoolSize = buf.int
        if (poolType != CHUNK_STRING_POOL) {
            throw IllegalArgumentException("Expected global string pool as first chunk")
        }

        val oldStringCount = buf.int
        val oldStyleCount = buf.int
        val oldFlags = buf.int
        val oldStringsStart = buf.int
        val oldStylesStart = buf.int

        val useUtf8 = (oldFlags and (1 shl 8)) != 0
        val newStringsData = ByteArrayOutputStream()
        val newOffsets = IntArray(updatedStrings.size)

        for (i in updatedStrings.indices) {
            newOffsets[i] = newStringsData.size()
            val s = updatedStrings[i]
            if (useUtf8) {
                val utf16Len = s.length
                val utf8Bytes = s.toByteArray(StandardCharsets.UTF_8)
                writeLen8(newStringsData, utf16Len)
                writeLen8(newStringsData, utf8Bytes.size)
                newStringsData.write(utf8Bytes)
                newStringsData.write(0)
            } else {
                val utf16Bytes = s.toByteArray(StandardCharsets.UTF_16LE)
                writeLen16(newStringsData, s.length)
                newStringsData.write(utf16Bytes)
                newStringsData.write(0)
                newStringsData.write(0)
            }
        }
        // Pad string data to 4-byte boundary
        while (newStringsData.size() % 4 != 0) {
            newStringsData.write(0)
        }

        val styleBytes = if (oldStyleCount > 0 && oldStylesStart > 0 && poolStart + oldStylesStart < poolStart + oldPoolSize) {
            val sStart = poolStart + oldStylesStart
            val sLen = (poolStart + oldPoolSize) - sStart
            originalBytes.copyOfRange(sStart, sStart + sLen)
        } else {
            ByteArray(0)
        }

        val headerAndOffsetsSize = poolHeaderSize + updatedStrings.size * 4 + oldStyleCount * 4
        val newStringsStart = headerAndOffsetsSize
        val newStylesStart = if (styleBytes.isNotEmpty()) newStringsStart + newStringsData.size() else 0
        val newPoolSize = newStringsStart + newStringsData.size() + styleBytes.size

        val oldStyleOffsetsBytes = if (oldStyleCount > 0) {
            val start = poolStart + poolHeaderSize + oldStringCount * 4
            originalBytes.copyOfRange(start, minOf(start + oldStyleCount * 4, poolStart + oldPoolSize))
        } else ByteArray(0)

        val tailStart = poolStart + oldPoolSize
        val tailBytes = originalBytes.copyOfRange(tailStart, originalBytes.size)
        val newTableSize = tableHeaderSize + newPoolSize + tailBytes.size

        val out = ByteArrayOutputStream(newTableSize)
        val headerOut = ByteBuffer.allocate(tableHeaderSize).order(ByteOrder.LITTLE_ENDIAN)
        headerOut.putShort(CHUNK_TABLE.toShort())
        headerOut.putShort(tableHeaderSize.toShort())
        headerOut.putInt(newTableSize)
        headerOut.putInt(packageCount)
        if (tableHeaderSize > 12) {
            headerOut.put(originalBytes, 12, tableHeaderSize - 12)
        }
        out.write(headerOut.array())

        val poolHeader = ByteBuffer.allocate(poolHeaderSize).order(ByteOrder.LITTLE_ENDIAN)
        poolHeader.putShort(CHUNK_STRING_POOL.toShort())
        poolHeader.putShort(poolHeaderSize.toShort())
        poolHeader.putInt(newPoolSize)
        poolHeader.putInt(updatedStrings.size)
        poolHeader.putInt(oldStyleCount)
        poolHeader.putInt(oldFlags)
        poolHeader.putInt(newStringsStart)
        poolHeader.putInt(newStylesStart)
        out.write(poolHeader.array())

        val offsetBuf = ByteBuffer.allocate(newOffsets.size * 4).order(ByteOrder.LITTLE_ENDIAN)
        newOffsets.forEach { offsetBuf.putInt(it) }
        out.write(offsetBuf.array())
        out.write(oldStyleOffsetsBytes)
        out.write(newStringsData.toByteArray())
        out.write(styleBytes)
        out.write(tailBytes)
        return out.toByteArray()
    }

    private fun writeLen8(out: ByteArrayOutputStream, len: Int) {
        if (len >= 0x80) {
            out.write(((len shr 8) and 0x7F) or 0x80)
            out.write(len and 0xFF)
        } else {
            out.write(len and 0x7F)
        }
    }

    private fun writeLen16(out: ByteArrayOutputStream, len: Int) {
        if (len >= 0x8000) {
            out.write(((len shr 16) and 0xFF) or 0x00)
            out.write(((len shr 24) and 0x7F) or 0x80)
            out.write(len and 0xFF)
            out.write((len shr 8) and 0xFF)
        } else {
            out.write(len and 0xFF)
            out.write((len shr 8) and 0xFF)
        }
    }
}
