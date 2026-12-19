package com.example.engine

import android.content.ContentValues
import android.database.sqlite.SQLiteDatabase
import java.io.File

data class SqliteTableSummary(
    val name: String,
    val rowCount: Long,
    val columns: List<String>
)

data class SqliteQueryResult(
    val columns: List<String>,
    val rows: List<List<String>>
)

object SqliteEngine {
    fun listTables(dbFile: File): List<SqliteTableSummary> {
        val tables = mutableListOf<SqliteTableSummary>()
        val db = SQLiteDatabase.openDatabase(dbFile.absolutePath, null, SQLiteDatabase.OPEN_READONLY)
        db.use {
            val names = mutableListOf<String>()
            it.rawQuery(
                "SELECT name FROM sqlite_master WHERE type='table' AND name NOT LIKE 'android_%' ORDER BY name",
                null
            ).use { c ->
                while (c.moveToNext()) names.add(c.getString(0))
            }
            for (name in names) {
                val cols = mutableListOf<String>()
                it.rawQuery("PRAGMA table_info(`$name`)", null).use { c ->
                    val nameIdx = c.getColumnIndex("name")
                    while (c.moveToNext()) {
                        if (nameIdx >= 0) cols.add(c.getString(nameIdx))
                    }
                }
                var count = 0L
                it.rawQuery("SELECT COUNT(*) FROM `$name`", null).use { c ->
                    if (c.moveToFirst()) count = c.getLong(0)
                }
                tables.add(SqliteTableSummary(name = name, rowCount = count, columns = cols))
            }
        }
        return tables
    }

    fun queryTable(dbFile: File, tableName: String, limit: Int = 100): SqliteQueryResult {
        val db = SQLiteDatabase.openDatabase(dbFile.absolutePath, null, SQLiteDatabase.OPEN_READONLY)
        return db.use {
            it.rawQuery("SELECT rowid AS _rowid_, * FROM `$tableName` LIMIT $limit", null).use { c ->
                val cols = c.columnNames.toList()
                val rows = mutableListOf<List<String>>()
                while (c.moveToNext()) {
                    val row = List(cols.size) { idx ->
                        if (c.isNull(idx)) "NULL" else c.getString(idx).orEmpty()
                    }
                    rows.add(row)
                }
                SqliteQueryResult(columns = cols, rows = rows)
            }
        }
    }

    fun runSql(dbFile: File, sql: String): SqliteQueryResult {
        val trimmed = sql.trim()
        val isSelect = trimmed.startsWith("SELECT", ignoreCase = true) ||
            trimmed.startsWith("PRAGMA", ignoreCase = true)
        val flags = if (isSelect) SQLiteDatabase.OPEN_READONLY else SQLiteDatabase.OPEN_READWRITE
        val db = SQLiteDatabase.openDatabase(dbFile.absolutePath, null, flags)
        return db.use {
            if (isSelect) {
                it.rawQuery(trimmed, null).use { c ->
                    val cols = c.columnNames.toList()
                    val rows = mutableListOf<List<String>>()
                    while (c.moveToNext()) {
                        rows.add(List(cols.size) { idx -> if (c.isNull(idx)) "NULL" else c.getString(idx).orEmpty() })
                    }
                    SqliteQueryResult(cols, rows)
                }
            } else {
                it.execSQL(trimmed)
                SqliteQueryResult(listOf("status"), listOf(listOf("Statement executed successfully.")))
            }
        }
    }

    fun updateCell(
        dbFile: File,
        tableName: String,
        rowid: Long,
        columnName: String,
        newValue: String
    ) {
        val db = SQLiteDatabase.openDatabase(dbFile.absolutePath, null, SQLiteDatabase.OPEN_READWRITE)
        db.use {
            val cv = ContentValues().apply { put(columnName, newValue) }
            it.update("`$tableName`", cv, "rowid = ?", arrayOf(rowid.toString()))
        }
    }

    fun deleteRow(dbFile: File, tableName: String, rowid: Long) {
        val db = SQLiteDatabase.openDatabase(dbFile.absolutePath, null, SQLiteDatabase.OPEN_READWRITE)
        db.use {
            it.delete("`$tableName`", "rowid = ?", arrayOf(rowid.toString()))
        }
    }
}
