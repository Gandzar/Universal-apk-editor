package com.example.engine

import java.nio.ByteBuffer
import java.nio.ByteOrder
import java.nio.charset.StandardCharsets

data class ManifestSummary(
    val packageName: String = "",
    val versionCode: String = "",
    val versionName: String = "",
    val minSdkVersion: String = "",
    val targetSdkVersion: String = "",
    val appLabel: String = "",
    val permissions: List<String> = emptyList(),
    val activities: List<String> = emptyList(),
    val services: List<String> = emptyList(),
    val receivers: List<String> = emptyList(),
    val providers: List<String> = emptyList(),
    val debuggable: Boolean = false,
    val isSplitApk: Boolean = false
)

data class AxmlDecodeResult(
    val xmlText: String,
    val summary: ManifestSummary,
    val stringCount: Int,
    val elementCount: Int
)

object AxmlEngine {
    private const val CHUNK_AXML_FILE = 0x0003
    private const val CHUNK_STRING_POOL = 0x0001
    private const val CHUNK_RESOURCE_IDS = 0x0180
    private const val CHUNK_START_NAMESPACE = 0x0100
    private const val CHUNK_END_NAMESPACE = 0x0101
    private const val CHUNK_START_TAG = 0x0102
    private const val CHUNK_END_TAG = 0x0103
    private const val CHUNK_TEXT = 0x0104

    private const val TYPE_NULL = 0x00
    private const val TYPE_REFERENCE = 0x01
    private const val TYPE_ATTRIBUTE = 0x02
    private const val TYPE_STRING = 0x03
    private const val TYPE_FLOAT = 0x04
    private const val TYPE_DIMENSION = 0x05
    private const val TYPE_FRACTION = 0x06
    private const val TYPE_INT_DEC = 0x10
    private const val TYPE_INT_HEX = 0x11
    private const val TYPE_INT_BOOLEAN = 0x12
    private const val TYPE_FIRST_COLOR = 0x1c
    private const val TYPE_LAST_COLOR = 0x1f

    fun decode(bytes: ByteArray): AxmlDecodeResult {
        if (bytes.size < 8) {
            throw IllegalArgumentException("File is too small to be a binary XML file.")
        }
        val buf = ByteBuffer.wrap(bytes).order(ByteOrder.LITTLE_ENDIAN)
        val fileType = buf.short.toInt() and 0xFFFF
        val headerSize = buf.short.toInt() and 0xFFFF
        val fileSize = buf.int
        if (fileType != CHUNK_AXML_FILE) {
            // If it is already plain text XML, return it nicely
            val asText = bytes.toString(StandardCharsets.UTF_8).trimStart()
            if (asText.startsWith("<")) {
                return AxmlDecodeResult(
                    xmlText = asText,
                    summary = ManifestSummary(),
                    stringCount = 0,
                    elementCount = 0
                )
            }
            throw IllegalArgumentException(
                "Not a compiled Android binary XML (magic 0x${fileType.toString(16)})."
            )
        }
        if (headerSize > 8 && headerSize <= bytes.size) {
            buf.position(headerSize)
        }

        var strings: List<String> = emptyList()
        var resourceIds = IntArray(0)
        val namespaces = mutableMapOf<String, String>()
        val pendingNs = mutableListOf<Pair<String, String>>()
        val sb = StringBuilder("<?xml version=\"1.0\" encoding=\"utf-8\"?>\n")
        var indent = 0
        var elementCount = 0

        var packageName = ""
        var versionCode = ""
        var versionName = ""
        var minSdk = ""
        var targetSdk = ""
        var appLabel = ""
        var debuggable = false
        var isSplit = false
        val permissions = mutableListOf<String>()
        val activities = mutableListOf<String>()
        val services = mutableListOf<String>()
        val receivers = mutableListOf<String>()
        val providers = mutableListOf<String>()

        val limit = minOf(fileSize, bytes.size)
        while (buf.position() + 8 <= limit) {
            val chunkStart = buf.position()
            val chunkType = buf.short.toInt() and 0xFFFF
            val chunkHeader = buf.short.toInt() and 0xFFFF
            val chunkSize = buf.int
            if (chunkSize < 8 || chunkStart + chunkSize > bytes.size) break

            when (chunkType) {
                CHUNK_STRING_POOL -> {
                    strings = readStringPool(bytes, chunkStart)
                }
                CHUNK_RESOURCE_IDS -> {
                    val count = (chunkSize - chunkHeader) / 4
                    buf.position(chunkStart + chunkHeader)
                    resourceIds = IntArray(count) { buf.int }
                }
                CHUNK_START_NAMESPACE -> {
                    buf.position(chunkStart + chunkHeader)
                    val prefixIdx = buf.int
                    val uriIdx = buf.int
                    val prefix = strings.getOrNull(prefixIdx) ?: "ns"
                    val uri = strings.getOrNull(uriIdx) ?: ""
                    namespaces[uri] = prefix
                    pendingNs.add(prefix to uri)
                }
                CHUNK_END_NAMESPACE -> {
                    // no-op for output formatting
                }
                CHUNK_START_TAG -> {
                    elementCount++
                    buf.position(chunkStart + chunkHeader)
                    val nsIdx = buf.int
                    val nameIdx = buf.int
                    val attrStart = buf.short.toInt() and 0xFFFF
                    val attrSize = buf.short.toInt() and 0xFFFF
                    val attrCount = buf.short.toInt() and 0xFFFF
                    buf.short // idIndex
                    buf.short // classIndex
                    buf.short // styleIndex

                    val tagNs = if (nsIdx >= 0) strings.getOrNull(nsIdx) else null
                    val tagName = strings.getOrNull(nameIdx) ?: "unknown"
                    val fullTag = prefixName(tagNs, tagName, namespaces)

                    repeat(indent) { sb.append("    ") }
                    sb.append("<").append(fullTag)

                    if (pendingNs.isNotEmpty()) {
                        for ((p, u) in pendingNs) {
                            sb.append("\n")
                            repeat(indent + 1) { sb.append("    ") }
                            sb.append("xmlns:").append(p).append("=\"").append(escapeXml(u)).append("\"")
                        }
                        pendingNs.clear()
                    }

                    val attrsBase = chunkStart + chunkHeader + attrStart
                    val attrMap = mutableMapOf<String, String>()
                    for (i in 0 until attrCount) {
                        val pos = attrsBase + i * maxOf(attrSize, 20)
                        if (pos + 20 > chunkStart + chunkSize) break
                        buf.position(pos)
                        val aNsIdx = buf.int
                        val aNameIdx = buf.int
                        val aRawStrIdx = buf.int
                        val aValSize = buf.short.toInt() and 0xFFFF
                        buf.get() // res0
                        val aValType = buf.get().toInt() and 0xFF
                        val aValData = buf.int

                        val aNs = if (aNsIdx >= 0) strings.getOrNull(aNsIdx) else null
                        var aName = strings.getOrNull(aNameIdx).orEmpty()
                        if (aName.isEmpty() && aNameIdx in resourceIds.indices) {
                            aName = resolveAndroidAttrName(resourceIds[aNameIdx])
                        }
                        val fullAttr = prefixName(aNs, aName, namespaces)
                        val rawValue = if (aRawStrIdx >= 0) strings.getOrNull(aRawStrIdx) else null
                        val formattedValue = formatAttributeValue(aValType, aValData, rawValue, strings)
                        attrMap[aName] = formattedValue

                        sb.append("\n")
                        repeat(indent + 1) { sb.append("    ") }
                        sb.append(fullAttr).append("=\"").append(escapeXml(formattedValue)).append("\"")
                    }
                    sb.append(">\n")
                    indent++

                    when (tagName) {
                        "manifest" -> {
                            packageName = attrMap["package"].orEmpty()
                            versionCode = attrMap["versionCode"].orEmpty()
                            versionName = attrMap["versionName"].orEmpty()
                            if (attrMap.containsKey("split")) isSplit = true
                        }
                        "uses-sdk" -> {
                            minSdk = attrMap["minSdkVersion"].orEmpty()
                            targetSdk = attrMap["targetSdkVersion"].orEmpty()
                        }
                        "application" -> {
                            appLabel = attrMap["label"].orEmpty()
                            debuggable = attrMap["debuggable"] == "true"
                        }
                        "uses-permission", "uses-permission-sdk-23" -> {
                            attrMap["name"]?.takeIf { it.isNotBlank() }?.let { permissions.add(it) }
                        }
                        "activity", "activity-alias" -> {
                            attrMap["name"]?.takeIf { it.isNotBlank() }?.let { activities.add(it) }
                        }
                        "service" -> {
                            attrMap["name"]?.takeIf { it.isNotBlank() }?.let { services.add(it) }
                        }
                        "receiver" -> {
                            attrMap["name"]?.takeIf { it.isNotBlank() }?.let { receivers.add(it) }
                        }
                        "provider" -> {
                            attrMap["name"]?.takeIf { it.isNotBlank() }?.let { providers.add(it) }
                        }
                    }
                }
                CHUNK_END_TAG -> {
                    indent = maxOf(0, indent - 1)
                    buf.position(chunkStart + chunkHeader)
                    val nsIdx = buf.int
                    val nameIdx = buf.int
                    val tagNs = if (nsIdx >= 0) strings.getOrNull(nsIdx) else null
                    val tagName = strings.getOrNull(nameIdx) ?: "unknown"
                    val fullTag = prefixName(tagNs, tagName, namespaces)
                    repeat(indent) { sb.append("    ") }
                    sb.append("</").append(fullTag).append(">\n")
                }
                CHUNK_TEXT -> {
                    buf.position(chunkStart + chunkHeader)
                    val textIdx = buf.int
                    val text = strings.getOrNull(textIdx).orEmpty().trim()
                    if (text.isNotEmpty()) {
                        repeat(indent) { sb.append("    ") }
                        sb.append(escapeXml(text)).append("\n")
                    }
                }
            }
            buf.position(chunkStart + chunkSize)
        }

        return AxmlDecodeResult(
            xmlText = sb.toString(),
            summary = ManifestSummary(
                packageName = packageName,
                versionCode = versionCode,
                versionName = versionName,
                minSdkVersion = minSdk,
                targetSdkVersion = targetSdk,
                appLabel = appLabel,
                permissions = permissions.distinct(),
                activities = activities.distinct(),
                services = services.distinct(),
                receivers = receivers.distinct(),
                providers = providers.distinct(),
                debuggable = debuggable,
                isSplitApk = isSplit
            ),
            stringCount = strings.size,
            elementCount = elementCount
        )
    }

    internal fun readStringPool(data: ByteArray, chunkStart: Int): List<String> {
        val buf = ByteBuffer.wrap(data).order(ByteOrder.LITTLE_ENDIAN)
        buf.position(chunkStart)
        buf.short // type
        val headerSize = buf.short.toInt() and 0xFFFF
        val chunkSize = buf.int
        val stringCount = buf.int
        buf.int // styleCount
        val flags = buf.int
        val stringsStart = buf.int
        buf.int // stylesStart

        val isUtf8 = (flags and (1 shl 8)) != 0
        val offsetsStart = chunkStart + headerSize
        val stringsDataStart = chunkStart + stringsStart
        val chunkEnd = minOf(chunkStart + chunkSize, data.size)

        val result = ArrayList<String>(maxOf(0, stringCount))
        for (i in 0 until stringCount) {
            val offsetPos = offsetsStart + i * 4
            if (offsetPos + 4 > chunkEnd) break
            buf.position(offsetPos)
            val strOffset = buf.int
            val pos = stringsDataStart + strOffset
            if (pos < 0 || pos >= chunkEnd) {
                result.add("")
                continue
            }
            result.add(
                if (isUtf8) readUtf8String(data, pos, chunkEnd)
                else readUtf16String(data, pos, chunkEnd)
            )
        }
        return result
    }

    private fun readUtf8String(data: ByteArray, start: Int, limit: Int): String {
        var idx = start
        // UTF-16 length (1 or 2 bytes)
        if (idx >= limit) return ""
        val u16First = data[idx++].toInt() and 0xFF
        if ((u16First and 0x80) != 0 && idx < limit) idx++
        // UTF-8 byte length (1 or 2 bytes)
        if (idx >= limit) return ""
        var byteLen = data[idx++].toInt() and 0xFF
        if ((byteLen and 0x80) != 0 && idx < limit) {
            byteLen = ((byteLen and 0x7F) shl 8) or (data[idx++].toInt() and 0xFF)
        }
        val safeLen = minOf(byteLen, maxOf(0, limit - idx))
        return String(data, idx, safeLen, StandardCharsets.UTF_8)
    }

    private fun readUtf16String(data: ByteArray, start: Int, limit: Int): String {
        var idx = start
        if (idx + 2 > limit) return ""
        var charLen = (data[idx].toInt() and 0xFF) or ((data[idx + 1].toInt() and 0xFF) shl 8)
        idx += 2
        if ((charLen and 0x8000) != 0 && idx + 2 <= limit) {
            val low = (data[idx].toInt() and 0xFF) or ((data[idx + 1].toInt() and 0xFF) shl 8)
            idx += 2
            charLen = ((charLen and 0x7FFF) shl 16) or low
        }
        val byteLen = minOf(charLen * 2, maxOf(0, limit - idx))
        return String(data, idx, byteLen, StandardCharsets.UTF_16LE)
    }

    private fun prefixName(ns: String?, name: String, namespaces: Map<String, String>): String {
        if (ns.isNullOrEmpty()) return name
        val prefix = namespaces[ns]
        return if (!prefix.isNullOrEmpty()) "$prefix:$name" else name
    }

    private fun formatAttributeValue(type: Int, data: Int, rawString: String?, strings: List<String>): String {
        if (!rawString.isNullOrEmpty() && type == TYPE_STRING) return rawString
        return when (type) {
            TYPE_STRING -> strings.getOrNull(data) ?: rawString.orEmpty()
            TYPE_REFERENCE -> "@0x${Integer.toHexString(data)}"
            TYPE_ATTRIBUTE -> "?0x${Integer.toHexString(data)}"
            TYPE_INT_DEC -> data.toString()
            TYPE_INT_HEX -> "0x${Integer.toHexString(data)}"
            TYPE_INT_BOOLEAN -> if (data != 0) "true" else "false"
            TYPE_FLOAT -> java.lang.Float.intBitsToFloat(data).toString()
            TYPE_DIMENSION -> decodeComplex(data, isFraction = false)
            TYPE_FRACTION -> decodeComplex(data, isFraction = true)
            in TYPE_FIRST_COLOR..TYPE_LAST_COLOR -> String.format("#%08X", data)
            TYPE_NULL -> rawString.orEmpty()
            else -> rawString ?: "0x${Integer.toHexString(data)}"
        }
    }

    private fun decodeComplex(data: Int, isFraction: Boolean): String {
        val mantissaShift = 8
        val radixShift = 4
        val radixMask = 0x3
        val unitMask = 0xF
        val mantissa = (data ushr mantissaShift)
        val radix = (data ushr radixShift) and radixMask
        val scale = when (radix) {
            0 -> 1f
            1 -> 1f / (1 shl 7)
            2 -> 1f / (1 shl 15)
            else -> 1f / (1 shl 23)
        }
        val value = mantissa * scale
        val unit = data and unitMask
        val suffix = if (isFraction) {
            if (unit == 0) "%" else "%p"
        } else {
            when (unit) {
                0 -> "px"
                1 -> "dp"
                2 -> "sp"
                3 -> "pt"
                4 -> "in"
                5 -> "mm"
                else -> "dp"
            }
        }
        return if (value % 1f == 0f) "${value.toInt()}$suffix" else "${"%.2f".format(value)}$suffix"
    }

    private fun resolveAndroidAttrName(resId: Int): String = when (resId) {
        0x01010000 -> "theme"
        0x01010001 -> "label"
        0x01010002 -> "icon"
        0x01010003 -> "name"
        0x0101000f -> "debuggable"
        0x01010010 -> "enabled"
        0x0101020c -> "minSdkVersion"
        0x0101021b -> "versionCode"
        0x0101021c -> "versionName"
        0x01010270 -> "targetSdkVersion"
        else -> "attr_${Integer.toHexString(resId)}"
    }

    private fun escapeXml(input: String): String =
        input.replace("&", "&amp;")
            .replace("<", "&lt;")
            .replace(">", "&gt;")
            .replace("\"", "&quot;")
}
