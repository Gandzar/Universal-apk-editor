package com.example.engine

object ColorSmaliUtils {
    fun argbToInt(a: Int, r: Int, g: Int, b: Int): Int {
        return ((a and 0xFF) shl 24) or
            ((r and 0xFF) shl 16) or
            ((g and 0xFF) shl 8) or
            (b and 0xFF)
    }

    fun intToHex(colorInt: Int): String = String.format("#%08X", colorInt)

    fun intToSmaliConst(colorInt: Int): String {
        return if (colorInt < 0) {
            "-0x${Integer.toHexString(-colorInt)}"
        } else {
            "0x${Integer.toHexString(colorInt)}"
        }
    }

    fun intToSmaliUnsigned(colorInt: Int): String {
        return "0x${Integer.toHexString(colorInt)}"
    }

    fun parseHexColor(input: String): Int? {
        val cleaned = input.trim().removePrefix("#").removePrefix("0x").removePrefix("0X")
        return when (cleaned.length) {
            6 -> cleaned.toLongOrNull(16)?.let { (0xFF000000L or it).toInt() }
            8 -> cleaned.toLongOrNull(16)?.toInt()
            else -> null
        }
    }

    fun parseSmaliLiteral(input: String): Int? {
        val cleaned = input.trim().lowercase()
        if (cleaned.startsWith("-0x")) {
            val mag = cleaned.removePrefix("-0x").toLongOrNull(16) ?: return null
            return (-mag).toInt()
        }
        if (cleaned.startsWith("0x")) {
            return cleaned.removePrefix("0x").toLongOrNull(16)?.toInt()
        }
        return cleaned.toLongOrNull()?.toInt()
    }
}
