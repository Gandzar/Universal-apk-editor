package com.example.engine

import org.junit.Assert.assertArrayEquals
import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertTrue
import org.junit.Test
import java.io.File
import java.nio.file.Files

class JournalCoreTest {

    private class InMemoryJournalStore : JournalMetadataStore {
        private val entries = linkedMapOf<String, JournalEntry>()
        private var headId: String? = null

        override fun getEntries(): List<JournalEntry> = entries.values.toList()
        override fun getHeadEntryId(): String? = headId
        override fun insertEntry(entry: JournalEntry) {
            entries[entry.id] = entry
        }
        override fun setHeadEntryId(entryId: String?) {
            headId = entryId
        }
        override fun deleteEntriesByIds(ids: Set<String>) {
            ids.forEach { entries.remove(it) }
        }
        override fun clearAll() {
            entries.clear()
            headId = null
        }
    }

    private fun newWorkspace(): Pair<File, ProjectJournalCore> {
        val root = Files.createTempDirectory("journal_test_").toFile()
        val filesDir = File(root, "files").apply { mkdirs() }
        val journalDir = File(root, ".journal").apply { mkdirs() }
        val core = ProjectJournalCore(
            projectFilesRoot = filesDir,
            journalRoot = journalDir,
            store = InMemoryJournalStore(),
            maxSteps = 200,
            maxSizeBytes = 50L * 1024L * 1024L
        )
        return filesDir to core
    }

    @Test
    fun editThreeFiles_undoThreeTimesAndRedoThreeTimes_matchesExactSha256() {
        val (filesDir, journal) = newWorkspace()
        try {
            val initial = mapOf(
                "a.txt" to "alpha-v0".toByteArray(),
                "b.txt" to "beta-v0".toByteArray(),
                "c.txt" to "gamma-v0".toByteArray()
            )
            initial.forEach { (k, v) -> File(filesDir, k).writeBytes(v) }
            val initialHashes = initial.mapValues { ProjectJournalCore.sha256(it.value) }

            journal.recordAndApply("MANUAL", "Edit A", listOf(FileMutation.WriteBytes("a.txt", "alpha-v1".toByteArray()))).getOrThrow()
            Thread.sleep(2)
            journal.recordAndApply("MANUAL", "Edit B", listOf(FileMutation.WriteBytes("b.txt", "beta-v1".toByteArray()))).getOrThrow()
            Thread.sleep(2)
            journal.recordAndApply("MANUAL", "Edit C", listOf(FileMutation.WriteBytes("c.txt", "gamma-v1".toByteArray()))).getOrThrow()

            val finalHashes = initial.keys.associateWith {
                ProjectJournalCore.sha256(File(filesDir, it).readBytes())
            }

            // Undo 3x
            journal.undo().getOrThrow()
            journal.undo().getOrThrow()
            journal.undo().getOrThrow()
            assertFalse(journal.canUndo())
            assertTrue(journal.canRedo())

            initialHashes.forEach { (name, expectedHash) ->
                val actualHash = ProjectJournalCore.sha256(File(filesDir, name).readBytes())
                assertEquals("Hash mismatch after Undo for $name", expectedHash, actualHash)
            }

            // Redo 3x
            journal.redo().getOrThrow()
            journal.redo().getOrThrow()
            journal.redo().getOrThrow()
            assertTrue(journal.canUndo())
            assertFalse(journal.canRedo())

            finalHashes.forEach { (name, expectedHash) ->
                val actualHash = ProjectJournalCore.sha256(File(filesDir, name).readBytes())
                assertEquals("Hash mismatch after Redo for $name", expectedHash, actualHash)
            }
        } finally {
            filesDir.parentFile?.deleteRecursively()
        }
    }

    @Test
    fun aiBatchOfTwelveFiles_isSingleUndoAndRedoStep() {
        val (filesDir, journal) = newWorkspace()
        try {
            val mutations = (1..12).map { i ->
                FileMutation.WriteBytes("smali/Class$i.smali", ".class public LClass$i;".toByteArray())
            }
            journal.recordAndApply("AI", "AI batch 12 files", mutations).getOrThrow()
            assertTrue(journal.canUndo())
            assertTrue((1..12).all { File(filesDir, "smali/Class$it.smali").exists() })

            // Single undo removes all 12 created files
            journal.undo().getOrThrow()
            assertFalse(journal.canUndo())
            assertTrue(journal.canRedo())
            assertTrue((1..12).none { File(filesDir, "smali/Class$it.smali").exists() })

            // Single redo restores all 12 files
            journal.redo().getOrThrow()
            assertTrue(journal.canUndo())
            assertFalse(journal.canRedo())
            assertTrue((1..12).all { File(filesDir, "smali/Class$it.smali").exists() })
        } finally {
            filesDir.parentFile?.deleteRecursively()
        }
    }

    @Test
    fun undoThenNewEdit_truncatesRedoBranch() {
        val (filesDir, journal) = newWorkspace()
        try {
            journal.recordAndApply("MANUAL", "Step 1", listOf(FileMutation.WriteBytes("note.txt", "one".toByteArray()))).getOrThrow()
            Thread.sleep(2)
            journal.recordAndApply("MANUAL", "Step 2", listOf(FileMutation.WriteBytes("note.txt", "two".toByteArray()))).getOrThrow()
            assertFalse(journal.canRedo())

            journal.undo().getOrThrow()
            assertTrue(journal.canRedo())

            journal.recordAndApply("MANUAL", "Branch B", listOf(FileMutation.WriteBytes("note.txt", "branch-b".toByteArray()))).getOrThrow()
            assertFalse("Redo branch must be cleared after new edit", journal.canRedo())
            assertEquals("branch-b", File(filesDir, "note.txt").readText())
        } finally {
            filesDir.parentFile?.deleteRecursively()
        }
    }

    @Test
    fun restoreFileVersion_producesByteForByteIdenticalBytes() {
        val (filesDir, journal) = newWorkspace()
        try {
            val v1Bytes = byteArrayOf(0x00, 0x01, 0x7F, -0x80, 0x42, 0x10, 0x20)
            val v2Bytes = byteArrayOf(0x11, 0x22, 0x33)
            val e1 = journal.recordAndApply("MANUAL", "Save v1", listOf(FileMutation.WriteBytes("bin/data.bin", v1Bytes))).getOrThrow()
            Thread.sleep(2)
            journal.recordAndApply("AI", "Overwrite v2", listOf(FileMutation.WriteBytes("bin/data.bin", v2Bytes))).getOrThrow()

            val history = journal.historyForFile("bin/data.bin")
            assertEquals(2, history.size)

            journal.restoreFileVersion(e1.id, "bin/data.bin", "MANUAL").getOrThrow()
            assertArrayEquals(v1Bytes, File(filesDir, "bin/data.bin").readBytes())
        } finally {
            filesDir.parentFile?.deleteRecursively()
        }
    }

    @Test
    fun pathTraversal_isRejectedSafely() {
        val (filesDir, journal) = newWorkspace()
        try {
            val res = journal.recordAndApply(
                actor = "AI",
                label = "Bad path",
                mutations = listOf(FileMutation.WriteBytes("../evil.txt", "nope".toByteArray()))
            )
            assertTrue("Expected traversal path to fail", res.isFailure)
            assertFalse(File(filesDir.parentFile, "evil.txt").exists())
        } finally {
            filesDir.parentFile?.deleteRecursively()
        }
    }
}
