package com.example.engine

import java.io.ByteArrayInputStream
import java.io.ByteArrayOutputStream
import java.io.File
import java.security.MessageDigest
import java.util.UUID
import java.util.zip.GZIPInputStream
import java.util.zip.GZIPOutputStream

sealed class FileMutation {
    abstract val relPath: String

    data class WriteBytes(override val relPath: String, val bytes: ByteArray) : FileMutation() {
        override fun equals(other: Any?): Boolean {
            if (this === other) return true
            if (other !is WriteBytes) return false
            return relPath == other.relPath && bytes.contentEquals(other.bytes)
        }
        override fun hashCode(): Int = 31 * relPath.hashCode() + bytes.contentHashCode()
    }

    data class Delete(override val relPath: String) : FileMutation()
    data class Rename(override val relPath: String, val newRelPath: String) : FileMutation()
}

data class JournalFileChange(
    val relPath: String,
    val beforeHash: String?,
    val afterHash: String?,
    val byteSize: Long
)

data class JournalEntry(
    val id: String,
    val timestamp: Long,
    val actor: String,
    val label: String,
    val changes: List<JournalFileChange>,
    val totalBytes: Long,
    val parentId: String?,
    val isCheckpoint: Boolean = false,
    val isExternalNote: Boolean = false,
    val note: String = ""
)

interface JournalMetadataStore {
    fun getEntries(): List<JournalEntry>
    fun getHeadEntryId(): String?
    fun insertEntry(entry: JournalEntry)
    fun setHeadEntryId(entryId: String?)
    fun deleteEntriesByIds(ids: Set<String>)
    fun clearAll()
}

/**
 * Pure Kotlin copy-on-write, SHA-256 deduplicated, atomic Undo/Redo Journal core.
 * Tested directly in JVM unit tests and backed on Android by [JournalSqliteStore].
 */
class ProjectJournalCore(
    private val projectFilesRoot: File,
    private val journalRoot: File,
    private val store: JournalMetadataStore,
    private val maxSteps: Int = 200,
    private val maxSizeBytes: Long = 500L * 1024L * 1024L
) {
    private val blobsDir = File(journalRoot, "blobs").apply { mkdirs() }

    @Synchronized
    fun canUndo(): Boolean = findCurrentEntry() != null

    @Synchronized
    fun canRedo(): Boolean = findNextRedoEntry() != null

    @Synchronized
    fun timeline(): List<JournalEntry> = store.getEntries().sortedByDescending { it.timestamp }

    @Synchronized
    fun currentHeadId(): String? = store.getHeadEntryId()

    @Synchronized
    fun historyForFile(relPath: String): List<JournalEntry> {
        val norm = normalizeRelPath(relPath)
        return store.getEntries()
            .filter { entry -> entry.changes.any { it.relPath == norm } }
            .sortedByDescending { it.timestamp }
    }

    @Synchronized
    fun readBlob(hash: String): ByteArray? {
        val f = blobFile(hash)
        if (!f.exists()) return null
        return GZIPInputStream(ByteArrayInputStream(f.readBytes())).use { it.readBytes() }
    }

    @Synchronized
    fun recordCheckpoint(actor: String, label: String): JournalEntry {
        truncateRedoBranchIfNeeded()
        val entry = JournalEntry(
            id = UUID.randomUUID().toString(),
            timestamp = System.currentTimeMillis(),
            actor = actor,
            label = label,
            changes = emptyList(),
            totalBytes = 0L,
            parentId = store.getHeadEntryId(),
            isCheckpoint = true
        )
        store.insertEntry(entry)
        store.setHeadEntryId(entry.id)
        pruneIfNeeded()
        return entry
    }

    @Synchronized
    fun recordExternalNote(actor: String, label: String, note: String): JournalEntry {
        val entry = JournalEntry(
            id = UUID.randomUUID().toString(),
            timestamp = System.currentTimeMillis(),
            actor = actor,
            label = label,
            changes = emptyList(),
            totalBytes = 0L,
            parentId = store.getHeadEntryId(),
            isExternalNote = true,
            note = note
        )
        store.insertEntry(entry)
        // External outputs do not move the undoable file head
        return entry
    }

    /**
     * Single write gateway: snapshots before/after hashes into compressed blobs,
     * applies all mutations atomically (temp write + rename), and rolls back on any error.
     */
    @Synchronized
    fun recordAndApply(
        actor: String,
        label: String,
        mutations: List<FileMutation>
    ): Result<JournalEntry> = runCatching {
        require(mutations.isNotEmpty()) { "No mutations supplied to Journal." }
        val expanded = expandMutations(mutations)
        if (expanded.isEmpty()) error("No valid file mutations to apply.")

        // Snapshot "before" state for every touched path
        val beforeSnapshots = linkedMapOf<String, ByteArray?>()
        val beforeHashes = linkedMapOf<String, String?>()
        for ((rel, _) in expanded) {
            val f = resolveSafe(rel)
            if (f.exists() && f.isFile) {
                val data = f.readBytes()
                val h = sha256(data)
                writeBlobIfMissing(h, data)
                beforeSnapshots[rel] = data
                beforeHashes[rel] = h
            } else {
                beforeSnapshots[rel] = null
                beforeHashes[rel] = null
            }
        }

        val appliedPaths = mutableListOf<String>()
        val changes = mutableListOf<JournalFileChange>()
        var totalBytes = 0L

        try {
            for ((rel, afterBytes) in expanded) {
                val target = resolveSafe(rel)
                if (afterBytes != null) {
                    writeAtomically(target, afterBytes)
                    val h = sha256(afterBytes)
                    writeBlobIfMissing(h, afterBytes)
                    changes.add(JournalFileChange(rel, beforeHashes[rel], h, afterBytes.size.toLong()))
                    totalBytes += afterBytes.size.toLong()
                } else {
                    if (target.exists()) target.deleteRecursively()
                    changes.add(JournalFileChange(rel, beforeHashes[rel], null, 0L))
                }
                appliedPaths.add(rel)
            }
        } catch (err: Throwable) {
            // Roll back every file modified in this failed batch
            for (rel in appliedPaths.reversed()) {
                runCatching {
                    val f = resolveSafe(rel)
                    val prev = beforeSnapshots[rel]
                    if (prev != null) writeAtomically(f, prev) else f.delete()
                }
            }
            throw err
        }

        truncateRedoBranchIfNeeded()
        val entry = JournalEntry(
            id = UUID.randomUUID().toString(),
            timestamp = System.currentTimeMillis(),
            actor = actor,
            label = label,
            changes = changes,
            totalBytes = totalBytes,
            parentId = store.getHeadEntryId()
        )
        store.insertEntry(entry)
        store.setHeadEntryId(entry.id)
        pruneIfNeeded()
        entry
    }

    @Synchronized
    fun undo(): Result<JournalEntry> = runCatching {
        val current = findCurrentEntry() ?: error("Nothing to undo.")
        if (current.changes.isNotEmpty()) {
            applyChanges(current.changes, useBefore = true)
        }
        store.setHeadEntryId(current.parentId)
        current
    }

    @Synchronized
    fun redo(): Result<JournalEntry> = runCatching {
        val next = findNextRedoEntry() ?: error("Nothing to redo.")
        if (next.changes.isNotEmpty()) {
            applyChanges(next.changes, useBefore = false)
        }
        store.setHeadEntryId(next.id)
        next
    }

    @Synchronized
    fun restoreFileVersion(entryId: String, relPath: String, actor: String): Result<JournalEntry> = runCatching {
        val norm = normalizeRelPath(relPath)
        val entry = store.getEntries().firstOrNull { it.id == entryId }
            ?: error("Journal entry not found.")
        val change = entry.changes.firstOrNull { it.relPath == norm }
            ?: error("File $norm not found in selected revision.")
        val targetHash = change.afterHash
        val mutation = if (targetHash != null) {
            val bytes = readBlob(targetHash) ?: error("Snapshot blob missing for $norm.")
            FileMutation.WriteBytes(norm, bytes)
        } else {
            FileMutation.Delete(norm)
        }
        recordAndApply(actor, "Restore $norm", listOf(mutation)).getOrThrow()
    }

    @Synchronized
    fun restoreToEntry(targetEntryId: String): Result<Int> = runCatching {
        val entries = store.getEntries()
        if (entries.none { it.id == targetEntryId }) error("Target entry not found.")
        var steps = 0
        // Walk backward along parent chain until we hit targetEntryId
        val head = store.getHeadEntryId()
        val ancestorIds = collectAncestors(head, entries)
        if (targetEntryId in ancestorIds) {
            while (store.getHeadEntryId() != targetEntryId) {
                undo().getOrThrow()
                steps++
            }
        } else {
            // Walk forward along redo path
            var guard = 0
            while (store.getHeadEntryId() != targetEntryId && guard < entries.size + 2) {
                val next = findNextRedoEntry() ?: error("Cannot reach target revision on active branch.")
                redo().getOrThrow()
                steps++
                guard++
                if (next.id == targetEntryId) break
            }
        }
        steps
    }

    @Synchronized
    fun clearHistory() {
        store.clearAll()
        blobsDir.listFiles()?.forEach { it.delete() }
    }

    @Synchronized
    fun collectGarbage(): Int {
        val referenced = HashSet<String>()
        for (entry in store.getEntries()) {
            for (c in entry.changes) {
                c.beforeHash?.let(referenced::add)
                c.afterHash?.let(referenced::add)
            }
        }
        var removed = 0
        blobsDir.listFiles()?.forEach { f ->
            val hash = f.name.removeSuffix(".gz")
            if (hash !in referenced && f.delete()) removed++
        }
        return removed
    }

    private fun applyChanges(changes: List<JournalFileChange>, useBefore: Boolean) {
        val rollbacks = mutableListOf<Pair<String, ByteArray?>>()
        try {
            for (change in changes.asReversed()) {
                val f = resolveSafe(change.relPath)
                rollbacks.add(change.relPath to if (f.exists() && f.isFile) f.readBytes() else null)
                val targetHash = if (useBefore) change.beforeHash else change.afterHash
                if (targetHash != null) {
                    val data = readBlob(targetHash) ?: error("Missing snapshot blob: $targetHash")
                    writeAtomically(f, data)
                } else {
                    if (f.exists()) f.deleteRecursively()
                }
            }
        } catch (err: Throwable) {
            rollbacks.asReversed().forEach { (rel, prev) ->
                runCatching {
                    val f = resolveSafe(rel)
                    if (prev != null) writeAtomically(f, prev) else f.delete()
                }
            }
            throw err
        }
    }

    private fun expandMutations(mutations: List<FileMutation>): List<Pair<String, ByteArray?>> {
        val result = linkedMapOf<String, ByteArray?>()
        for (m in mutations) {
            when (m) {
                is FileMutation.WriteBytes -> {
                    val norm = normalizeRelPath(m.relPath)
                    result[norm] = m.bytes
                }
                is FileMutation.Delete -> {
                    val norm = normalizeRelPath(m.relPath)
                    val target = resolveSafe(norm)
                    if (target.exists() && target.isDirectory) {
                        target.walkTopDown().filter { it.isFile }.forEach { child ->
                            result[child.relativeTo(projectFilesRoot).invariantSeparatorsPath] = null
                        }
                    } else {
                        result[norm] = null
                    }
                }
                is FileMutation.Rename -> {
                    val srcNorm = normalizeRelPath(m.relPath)
                    val dstNorm = normalizeRelPath(m.newRelPath)
                    val srcFile = resolveSafe(srcNorm)
                    if (srcFile.exists() && srcFile.isFile) {
                        result[dstNorm] = srcFile.readBytes()
                        result[srcNorm] = null
                    }
                }
            }
        }
        return result.entries.map { it.key to it.value }
    }

    private fun truncateRedoBranchIfNeeded() {
        val head = store.getHeadEntryId()
        val entries = store.getEntries()
        val keepIds = collectAncestors(head, entries)
        val toDelete = entries
            .filter { !it.isExternalNote && it.id !in keepIds }
            .map { it.id }
            .toSet()
        if (toDelete.isNotEmpty()) {
            store.deleteEntriesByIds(toDelete)
        }
    }

    private fun pruneIfNeeded() {
        val undoable = store.getEntries().filter { !it.isExternalNote }.sortedBy { it.timestamp }
        val toDrop = mutableSetOf<String>()
        if (undoable.size > maxSteps) {
            val excess = undoable.size - maxSteps
            undoable.take(excess).forEach { toDrop.add(it.id) }
        }
        var totalBlobBytes = blobsDir.listFiles()?.sumOf { it.length() } ?: 0L
        if (totalBlobBytes > maxSizeBytes) {
            for (entry in undoable) {
                if (entry.id in toDrop) continue
                if (entry.id == store.getHeadEntryId()) break
                toDrop.add(entry.id)
                totalBlobBytes -= entry.totalBytes
                if (totalBlobBytes <= maxSizeBytes) break
            }
        }
        if (toDrop.isNotEmpty()) {
            store.deleteEntriesByIds(toDrop)
            collectGarbage()
        }
    }

    private fun findCurrentEntry(): JournalEntry? {
        val headId = store.getHeadEntryId() ?: return null
        return store.getEntries().firstOrNull { it.id == headId && !it.isExternalNote }
    }

    private fun findNextRedoEntry(): JournalEntry? {
        val headId = store.getHeadEntryId()
        return store.getEntries()
            .filter { !it.isExternalNote && it.parentId == headId }
            .maxByOrNull { it.timestamp }
    }

    private fun collectAncestors(startId: String?, all: List<JournalEntry>): Set<String> {
        val map = all.associateBy { it.id }
        val set = HashSet<String>()
        var cursor = startId
        while (cursor != null && set.add(cursor)) {
            cursor = map[cursor]?.parentId
        }
        return set
    }

    private fun resolveSafe(relPath: String): File {
        val norm = normalizeRelPath(relPath)
        val rootCanonical = projectFilesRoot.canonicalFile
        val target = File(rootCanonical, norm).canonicalFile
        val rootPrefix = rootCanonical.path + File.separator
        require(target.path == rootCanonical.path || target.path.startsWith(rootPrefix)) {
            "Unsafe path outside project workspace: $relPath"
        }
        return target
    }

    private fun normalizeRelPath(raw: String): String {
        val clean = raw.replace('\\', '/').trimStart('/').trim()
        require(clean.isNotEmpty() && !clean.split('/').any { it == ".." }) {
            "Invalid relative path: $raw"
        }
        return clean
    }

    private fun writeAtomically(target: File, data: ByteArray) {
        target.parentFile?.mkdirs()
        val tmp = File(target.parentFile, "${target.name}.journal_tmp")
        tmp.writeBytes(data)
        if (!tmp.renameTo(target)) {
            tmp.copyTo(target, overwrite = true)
            tmp.delete()
        }
    }

    private fun writeBlobIfMissing(hash: String, data: ByteArray) {
        val outFile = blobFile(hash)
        if (outFile.exists()) return
        val bos = ByteArrayOutputStream()
        GZIPOutputStream(bos).use { it.write(data) }
        writeAtomically(outFile, bos.toByteArray())
    }

    private fun blobFile(hash: String): File = File(blobsDir, "$hash.gz")

    companion object {
        fun sha256(bytes: ByteArray): String {
            val md = MessageDigest.getInstance("SHA-256")
            return md.digest(bytes).joinToString("") { "%02x".format(it) }
        }
    }
}
