package com.example.engine

import android.content.ContentValues
import android.content.Context
import android.database.sqlite.SQLiteDatabase
import android.database.sqlite.SQLiteOpenHelper
import org.json.JSONArray
import org.json.JSONObject
import java.io.File

/**
 * Built-in Android SQLiteOpenHelper persistence store for per-project Undo/Redo Journals.
 * Zero external database dependencies, parameterized queries, survives app restarts.
 */
class JournalSqliteStore(
    context: Context,
    journalDir: File
) : SQLiteOpenHelper(
    context,
    File(journalDir.apply { mkdirs() }, "journal.db").absolutePath,
    null,
    1
), JournalMetadataStore {

    override fun onCreate(db: SQLiteDatabase) {
        db.execSQL(
            """
            CREATE TABLE IF NOT EXISTS entries (
                id TEXT PRIMARY KEY,
                timestamp INTEGER NOT NULL,
                actor TEXT NOT NULL,
                label TEXT NOT NULL,
                changes_json TEXT NOT NULL,
                total_bytes INTEGER NOT NULL,
                parent_id TEXT,
                is_checkpoint INTEGER NOT NULL,
                is_external INTEGER NOT NULL,
                note TEXT NOT NULL
            )
            """.trimIndent()
        )
        db.execSQL(
            """
            CREATE TABLE IF NOT EXISTS meta (
                key TEXT PRIMARY KEY,
                value TEXT
            )
            """.trimIndent()
        )
    }

    override fun onUpgrade(db: SQLiteDatabase, oldVersion: Int, newVersion: Int) = Unit

    override fun getEntries(): List<JournalEntry> {
        val db = readableDatabase
        val list = mutableListOf<JournalEntry>()
        db.rawQuery(
            "SELECT id, timestamp, actor, label, changes_json, total_bytes, parent_id, is_checkpoint, is_external, note FROM entries ORDER BY timestamp ASC",
            null
        ).use { cursor ->
            while (cursor.moveToNext()) {
                val changes = decodeChanges(cursor.getString(4))
                list.add(
                    JournalEntry(
                        id = cursor.getString(0),
                        timestamp = cursor.getLong(1),
                        actor = cursor.getString(2),
                        label = cursor.getString(3),
                        changes = changes,
                        totalBytes = cursor.getLong(5),
                        parentId = if (cursor.isNull(6)) null else cursor.getString(6),
                        isCheckpoint = cursor.getInt(7) != 0,
                        isExternalNote = cursor.getInt(8) != 0,
                        note = cursor.getString(9)
                    )
                )
            }
        }
        return list
    }

    override fun getHeadEntryId(): String? {
        readableDatabase.rawQuery("SELECT value FROM meta WHERE key = ?", arrayOf("head_id")).use { c ->
            return if (c.moveToFirst() && !c.isNull(0)) c.getString(0) else null
        }
    }

    override fun insertEntry(entry: JournalEntry) {
        val values = ContentValues().apply {
            put("id", entry.id)
            put("timestamp", entry.timestamp)
            put("actor", entry.actor)
            put("label", entry.label)
            put("changes_json", encodeChanges(entry.changes))
            put("total_bytes", entry.totalBytes)
            if (entry.parentId != null) put("parent_id", entry.parentId) else putNull("parent_id")
            put("is_checkpoint", if (entry.isCheckpoint) 1 else 0)
            put("is_external", if (entry.isExternalNote) 1 else 0)
            put("note", entry.note)
        }
        writableDatabase.insertWithOnConflict("entries", null, values, SQLiteDatabase.CONFLICT_REPLACE)
    }

    override fun setHeadEntryId(entryId: String?) {
        val values = ContentValues().apply {
            put("key", "head_id")
            if (entryId != null) put("value", entryId) else putNull("value")
        }
        writableDatabase.insertWithOnConflict("meta", null, values, SQLiteDatabase.CONFLICT_REPLACE)
    }

    override fun deleteEntriesByIds(ids: Set<String>) {
        if (ids.isEmpty()) return
        val db = writableDatabase
        db.beginTransaction()
        try {
            for (id in ids) {
                db.delete("entries", "id = ?", arrayOf(id))
            }
            db.setTransactionSuccessful()
        } finally {
            db.endTransaction()
        }
    }

    override fun clearAll() {
        val db = writableDatabase
        db.beginTransaction()
        try {
            db.delete("entries", null, null)
            db.delete("meta", null, null)
            db.setTransactionSuccessful()
        } finally {
            db.endTransaction()
        }
    }

    private fun encodeChanges(changes: List<JournalFileChange>): String {
        val arr = JSONArray()
        for (c in changes) {
            arr.put(
                JSONObject().apply {
                    put("relPath", c.relPath)
                    if (c.beforeHash != null) put("beforeHash", c.beforeHash)
                    if (c.afterHash != null) put("afterHash", c.afterHash)
                    put("byteSize", c.byteSize)
                }
            )
        }
        return arr.toString()
    }

    private fun decodeChanges(raw: String): List<JournalFileChange> {
        return runCatching {
            val arr = JSONArray(raw)
            buildList {
                for (i in 0 until arr.length()) {
                    val o = arr.optJSONObject(i) ?: continue
                    add(
                        JournalFileChange(
                            relPath = o.optString("relPath"),
                            beforeHash = if (o.has("beforeHash")) o.optString("beforeHash") else null,
                            afterHash = if (o.has("afterHash")) o.optString("afterHash") else null,
                            byteSize = o.optLong("byteSize", 0L)
                        )
                    )
                }
            }
        }.getOrDefault(emptyList())
    }
}

object ProjectJournalFactory {
    private val cache = mutableMapOf<String, ProjectJournalCore>()

    @Synchronized
    fun forProject(context: Context, project: ApkProject, maxSteps: Int = 200, maxSizeMb: Int = 500): ProjectJournalCore {
        val key = "${project.rootDir.absolutePath}:$maxSteps:$maxSizeMb"
        return cache.getOrPut(key) {
            val filesRoot = File(project.rootDir, "files").apply { mkdirs() }
            val journalDir = File(project.rootDir, ".journal").apply { mkdirs() }
            val store = JournalSqliteStore(context.applicationContext, journalDir)
            ProjectJournalCore(
                projectFilesRoot = filesRoot,
                journalRoot = journalDir,
                store = store,
                maxSteps = maxSteps,
                maxSizeBytes = maxSizeMb.toLong() * 1024L * 1024L
            )
        }
    }
}
