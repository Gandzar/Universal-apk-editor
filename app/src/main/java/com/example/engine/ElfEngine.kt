package com.example.engine

import java.nio.ByteBuffer
import java.nio.ByteOrder
import java.nio.charset.StandardCharsets

data class ElfSection(
    val name: String,
    val type: String,
    val offset: Long,
    val size: Long
)

data class ElfStringEntry(
    val sectionName: String,
    val fileOffset: Long,
    val maxByteLength: Int,
    val value: String
)

data class ElfParseResult(
    val is64Bit: Boolean,
    val isLittleEndian: Boolean,
    val machine: String,
    val elfType: String,
    val entryPointHex: String,
    val sections: List<ElfSection>,
    val strings: List<ElfStringEntry>,
    val rawBytes: ByteArray
)

object ElfEngine {
    fun parse(bytes: ByteArray): ElfParseResult {
        if (bytes.size < 52 ||
            bytes[0] != 0x7F.toByte() ||
            bytes[1] != 'E'.code.toByte() ||
            bytes[2] != 'L'.code.toByte() ||
            bytes[3] != 'F'.code.toByte()
        ) {
            throw IllegalArgumentException("Not a valid ELF (.so) binary file.")
        }

        val elfClass = bytes[4].toInt() and 0xFF
        val is64 = elfClass == 2
        val dataEnc = bytes[5].toInt() and 0xFF
        val isLe = dataEnc != 2
        val order = if (isLe) ByteOrder.LITTLE_ENDIAN else ByteOrder.BIG_ENDIAN
        val buf = ByteBuffer.wrap(bytes).order(order)

        buf.position(16)
        val eType = buf.short.toInt() and 0xFFFF
        val eMachine = buf.short.toInt() and 0xFFFF
        buf.int // e_version

        val entryPoint: Long
        val shOff: Long
        val shEntSize: Int
        val shNum: Int
        val shStrNdx: Int

        if (is64) {
            entryPoint = buf.long
            buf.long // e_phoff
            shOff = buf.long
            buf.int // e_flags
            buf.short // e_ehsize
            buf.short // e_phentsize
            buf.short // e_phnum
            shEntSize = buf.short.toInt() and 0xFFFF
            shNum = buf.short.toInt() and 0xFFFF
            shStrNdx = buf.short.toInt() and 0xFFFF
        } else {
            entryPoint = buf.int.toLong() and 0xFFFFFFFFL
            buf.int // e_phoff
            shOff = buf.int.toLong() and 0xFFFFFFFFL
            buf.int // e_flags
            buf.short // e_ehsize
            buf.short // e_phentsize
            buf.short // e_phnum
            shEntSize = buf.short.toInt() and 0xFFFF
            shNum = buf.short.toInt() and 0xFFFF
            shStrNdx = buf.short.toInt() and 0xFFFF
        }

        val rawSections = mutableListOf<RawSection>()
        if (shOff > 0 && shEntSize > 0 && shNum > 0) {
            for (i in 0 until minOf(shNum, 256)) {
                val pos = (shOff + i.toLong() * shEntSize).toInt()
                if (pos < 0 || pos + shEntSize > bytes.size) break
                buf.position(pos)
                val nameOff = buf.int
                val sType = buf.int
                if (is64) {
                    buf.long // flags
                    buf.long // addr
                    val off = buf.long
                    val size = buf.long
                    rawSections.add(RawSection(nameOff, sType, off, size))
                } else {
                    buf.int // flags
                    buf.int // addr
                    val off = buf.int.toLong() and 0xFFFFFFFFL
                    val size = buf.int.toLong() and 0xFFFFFFFFL
                    rawSections.add(RawSection(nameOff, sType, off, size))
                }
            }
        }

        val shStrTab = rawSections.getOrNull(shStrNdx)
        val sections = rawSections.mapIndexed { idx, s ->
            val name = if (shStrTab != null && shStrTab.offset + s.nameOff < bytes.size) {
                readNullTerminated(bytes, (shStrTab.offset + s.nameOff).toInt())
            } else {
                "section_$idx"
            }
            ElfSection(
                name = name.ifBlank { "section_$idx" },
                type = sectionTypeName(s.type),
                offset = s.offset,
                size = s.size
            )
        }

        val strings = mutableListOf<ElfStringEntry>()
        val targetSections = sections.filter {
            it.name in listOf(".rodata", ".dynstr", ".strtab", ".data") && it.size > 0
        }
        for (sec in targetSections) {
            extractPrintableStrings(bytes, sec.name, sec.offset, sec.size, strings)
            if (strings.size >= 2500) break
        }

        return ElfParseResult(
            is64Bit = is64,
            isLittleEndian = isLe,
            machine = machineName(eMachine),
            elfType = typeName(eType),
            entryPointHex = "0x${entryPoint.toString(16)}",
            sections = sections,
            strings = strings,
            rawBytes = bytes
        )
    }

    fun patchStringInPlace(
        original: ByteArray,
        entry: ElfStringEntry,
        replacement: String
    ): ByteArray {
        val newBytes = replacement.toByteArray(StandardCharsets.UTF_8)
        if (newBytes.size > entry.maxByteLength) {
            throw IllegalArgumentException(
                "Replacement (${newBytes.size} bytes) exceeds fixed slot capacity (${entry.maxByteLength} bytes)."
            )
        }
        val copy = original.copyOf()
        val off = entry.fileOffset.toInt()
        for (i in 0 until entry.maxByteLength) {
            copy[off + i] = if (i < newBytes.size) newBytes[i] else 0
        }
        if (off + entry.maxByteLength < copy.size) {
            copy[off + entry.maxByteLength] = 0
        }
        return copy
    }

    private fun extractPrintableStrings(
        bytes: ByteArray,
        sectionName: String,
        offset: Long,
        size: Long,
        out: MutableList<ElfStringEntry>
    ) {
        val start = offset.toInt().coerceAtLeast(0)
        val end = minOf(bytes.size.toLong(), offset + size).toInt()
        var idx = start
        while (idx < end && out.size < 2500) {
            if (isPrintableAscii(bytes[idx])) {
                val strStart = idx
                while (idx < end && isPrintableAscii(bytes[idx])) {
                    idx++
                }
                val len = idx - strStart
                if (len >= 3 && idx < end && bytes[idx] == 0.toByte()) {
                    val str = String(bytes, strStart, len, StandardCharsets.UTF_8)
                    out.add(
                        ElfStringEntry(
                            sectionName = sectionName,
                            fileOffset = strStart.toLong(),
                            maxByteLength = len,
                            value = str
                        )
                    )
                }
            }
            idx++
        }
    }

    private fun isPrintableAscii(b: Byte): Boolean {
        val c = b.toInt() and 0xFF
        return c in 0x20..0x7E
    }

    private fun readNullTerminated(bytes: ByteArray, start: Int): String {
        if (start < 0 || start >= bytes.size) return ""
        var end = start
        while (end < bytes.size && bytes[end] != 0.toByte() && end - start < 128) end++
        return String(bytes, start, end - start, StandardCharsets.UTF_8)
    }

    private fun machineName(m: Int): String = when (m) {
        3 -> "x86"
        40 -> "ARM (32-bit)"
        62 -> "x86_64"
        183 -> "AArch64 (arm64-v8a)"
        243 -> "RISC-V"
        else -> "Machine #$m"
    }

    private fun typeName(t: Int): String = when (t) {
        1 -> "ET_REL (Relocatable)"
        2 -> "ET_EXEC (Executable)"
        3 -> "ET_DYN (Shared Object)"
        else -> "Type #$t"
    }

    private fun sectionTypeName(t: Int): String = when (t) {
        0 -> "NULL"
        1 -> "PROGBITS"
        2 -> "SYMTAB"
        3 -> "STRTAB"
        4 -> "RELA"
        6 -> "DYNAMIC"
        8 -> "NOBITS"
        11 -> "DYNSYM"
        else -> "0x${t.toString(16)}"
    }

    private data class RawSection(val nameOff: Int, val type: Int, val offset: Long, val size: Long)
}
