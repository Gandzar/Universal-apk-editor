package com.example.engine

import android.content.ContentValues
import android.content.Context
import android.database.sqlite.SQLiteDatabase
import android.database.sqlite.SQLiteOpenHelper
import java.io.File
import java.io.PrintWriter
import java.io.StringWriter
import java.nio.charset.StandardCharsets
import java.util.Date

data class ChatHistoryRow(
    val id: Long,
    val role: String,
    val content: String,
    val timestamp: Long
)

/**
 * Local SQLite chat history store with token-trimmed context window (~4 chars/token).
 * Ports ai.hybrid.ChatDb cleanly with parameterized queries.
 */
class ChatDbHelper(context: Context) : SQLiteOpenHelper(context.applicationContext, "ai_hybrid_chat.db", null, 1) {
    override fun onCreate(db: SQLiteDatabase) {
        db.execSQL("CREATE TABLE IF NOT EXISTS msg(id INTEGER PRIMARY KEY AUTOINCREMENT, session TEXT, role TEXT, content TEXT, ts INTEGER)")
        db.execSQL("CREATE INDEX IF NOT EXISTS idx_msg_session ON msg(session, id)")
    }

    override fun onUpgrade(db: SQLiteDatabase, oldVersion: Int, newVersion: Int) = Unit

    fun addMessage(session: String = "chat", role: String, content: String): Long {
        val cv = ContentValues().apply {
            put("session", session)
            put("role", role)
            put("content", content)
            put("ts", System.currentTimeMillis())
        }
        return writableDatabase.insert("msg", null, cv)
    }

    fun recentMessages(session: String = "chat", limit: Int = 80): List<ChatHistoryRow> {
        val out = mutableListOf<ChatHistoryRow>()
        readableDatabase.rawQuery(
            "SELECT id, role, content, ts FROM msg WHERE session=? ORDER BY id DESC LIMIT ?",
            arrayOf(session, limit.toString())
        ).use { c ->
            while (c.moveToNext()) {
                out.add(
                    ChatHistoryRow(
                        id = c.getLong(0),
                        role = c.getString(1),
                        content = c.getString(2),
                        timestamp = c.getLong(3)
                    )
                )
            }
        }
        return out.asReversed()
    }

    fun contextWindow(session: String = "chat", maxTokens: Int = 6000): List<AiChatMessage> {
        val rows = recentMessages(session, 60)
        val selected = mutableListOf<AiChatMessage>()
        var used = 0
        for (row in rows.asReversed()) {
            used += row.content.length / 4 + 4
            if (used > maxTokens && selected.isNotEmpty()) break
            selected.add(AiChatMessage(row.role, row.content))
        }
        selected.reverse()
        while (selected.isNotEmpty() && selected.first().role != "user") {
            selected.removeAt(0)
        }
        return selected
    }

    fun clearSession(session: String = "chat") {
        writableDatabase.delete("msg", "session=?", arrayOf(session))
    }
}

/**
 * Uncaught crash recorder (ports ai.hybrid.AiCrashHandler).
 * Records stack trace locally only when AI is enabled, then delegates back to previous handler.
 */
class AiCrashTracker private constructor(
    private val context: Context,
    private val previous: Thread.UncaughtExceptionHandler?
) : Thread.UncaughtExceptionHandler {

    override fun uncaughtException(t: Thread, e: Throwable) {
        runCatching {
            val sw = StringWriter()
            e.printStackTrace(PrintWriter(sw))
            val f = lastCrashFile(context)
            f.parentFile?.mkdirs()
            val text = "${Date()}\nThread: ${t.name}\n\n$sw"
            f.writeText(text, StandardCharsets.UTF_8)
        }
        previous?.uncaughtException(t, e)
    }

    companion object {
        fun install(context: Context) {
            val cur = Thread.getDefaultUncaughtExceptionHandler()
            if (cur is AiCrashTracker) return
            Thread.setDefaultUncaughtExceptionHandler(AiCrashTracker(context.applicationContext, cur))
        }

        fun lastCrashFile(context: Context): File = File(File(context.filesDir, "ai_logs"), "last_crash.txt")

        fun readLastCrash(context: Context): String? {
            val f = lastCrashFile(context)
            if (!f.isFile) return null
            return runCatching { ApkResourceIndex.readBoundedText(f, 20_000) }.getOrNull()
        }

        fun clearLastCrash(context: Context) {
            runCatching { lastCrashFile(context).delete() }
        }
    }
}

/**
 * Local offline voice navigation command router (ports ai.hybrid.VoiceCommands).
 */
enum class VoiceNavTarget { AI_SETTINGS, AI_CODE, AI_SEARCH, AI_HUB, HOME }

object HybridVoiceCommands {
    fun matchNavigation(spoken: String): VoiceNavTarget? {
        val s = spoken.lowercase()
        if (s.length >= 42) return null
        return when {
            s.contains("pengaturan") || s.contains("setting") -> VoiceNavTarget.AI_SETTINGS
            s.contains("kode") || s.contains("debug") || s.contains("build") -> VoiceNavTarget.AI_CODE
            s.contains("cari") || s.contains("search") -> VoiceNavTarget.AI_SEARCH
            s.contains("hub") || s.contains("beranda") -> VoiceNavTarget.AI_HUB
            s.contains("manual") || s.contains("apk editor") -> VoiceNavTarget.HOME
            else -> null
        }
    }
}
