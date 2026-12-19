package com.example.engine

import android.content.Context
import android.net.Uri
import android.provider.OpenableColumns
import java.io.ByteArrayOutputStream
import java.io.File
import java.io.FileOutputStream
import java.nio.charset.StandardCharsets
import java.util.Properties
import java.util.zip.CRC32
import java.util.zip.ZipEntry
import java.util.zip.ZipFile
import java.util.zip.ZipInputStream
import java.util.zip.ZipOutputStream

data class ApkEntryItem(
    val path: String,
    val name: String,
    val isDirectory: Boolean,
    val sizeBytes: Long,
    val compressedBytes: Long
)

data class ApkProject(
    val id: String,
    val name: String,
    val packageName: String,
    val versionName: String,
    val versionCode: String,
    val sourcePath: String,
    val rootDir: File,
    val createdAt: Long,
    val entryCount: Int
)

data class SplitPartInfo(
    val entryName: String,
    val sizeBytes: Long,
    val isBase: Boolean,
    val selected: Boolean = true
)

object ApkWorkspaceEngine {
    fun projectsRoot(context: Context): File = File(context.filesDir, "projects").apply { mkdirs() }
    fun exportsRoot(context: Context): File = File(context.filesDir, "exports").apply { mkdirs() }
    fun keystoreRoot(context: Context): File = File(context.filesDir, "keystore").apply { mkdirs() }

    fun copyUriToTempFile(context: Context, uri: Uri, defaultName: String): File {
        val displayName = queryDisplayName(context, uri) ?: defaultName
        val safeName = displayName.replace(Regex("[^a-zA-Z0-9._-]"), "_")
        val tempFile = File(context.cacheDir, "import_${System.currentTimeMillis()}_$safeName")
        context.contentResolver.openInputStream(uri)?.use { input ->
            FileOutputStream(tempFile).use { output ->
                input.copyTo(output)
            }
        } ?: throw IllegalStateException("Cannot open selected file URI.")
        return tempFile
    }

    fun queryDisplayName(context: Context, uri: Uri): String? {
        if (uri.scheme == "file") return File(uri.path.orEmpty()).name
        context.contentResolver.query(uri, arrayOf(OpenableColumns.DISPLAY_NAME), null, null, null)
            ?.use { cursor ->
                if (cursor.moveToFirst()) {
                    val idx = cursor.getColumnIndex(OpenableColumns.DISPLAY_NAME)
                    if (idx >= 0) return cursor.getString(idx)
                }
            }
        return uri.lastPathSegment
    }

    fun createProjectFromApk(context: Context, apkFile: File, displayTitle: String? = null): ApkProject {
        val id = "prj_${System.currentTimeMillis()}"
        val prjDir = File(projectsRoot(context), id).apply { mkdirs() }
        val extractDir = File(prjDir, "files").apply { mkdirs() }
        val sourceCopy = File(prjDir, "source.apk")
        apkFile.copyTo(sourceCopy, overwrite = true)

        var count = 0
        ZipFile(sourceCopy).use { zip ->
            val entries = zip.entries()
            while (entries.hasMoreElements()) {
                val entry = entries.nextElement()
                val outFile = File(extractDir, entry.name)
                if (!outFile.canonicalPath.startsWith(extractDir.canonicalPath)) continue
                if (entry.isDirectory) {
                    outFile.mkdirs()
                } else {
                    outFile.parentFile?.mkdirs()
                    zip.getInputStream(entry).use { ins ->
                        FileOutputStream(outFile).use { outs -> ins.copyTo(outs) }
                    }
                    count++
                }
            }
        }

        val manifestFile = File(extractDir, "AndroidManifest.xml")
        val summary = if (manifestFile.exists()) {
            runCatching { AxmlEngine.decode(manifestFile.readBytes()).summary }.getOrNull()
        } else null

        val projName = displayTitle?.takeIf { it.isNotBlank() }
            ?: summary?.appLabel?.takeIf { it.isNotBlank() && !it.startsWith("@") }
            ?: summary?.packageName?.takeIf { it.isNotBlank() }
            ?: apkFile.nameWithoutExtension

        val props = Properties().apply {
            setProperty("id", id)
            setProperty("name", projName)
            setProperty("packageName", summary?.packageName.orEmpty())
            setProperty("versionName", summary?.versionName.orEmpty())
            setProperty("versionCode", summary?.versionCode.orEmpty())
            setProperty("sourcePath", sourceCopy.absolutePath)
            setProperty("createdAt", System.currentTimeMillis().toString())
            setProperty("entryCount", count.toString())
        }
        File(prjDir, "project.properties").outputStream().use { props.store(it, null) }

        return ApkProject(
            id = id,
            name = projName,
            packageName = summary?.packageName.orEmpty(),
            versionName = summary?.versionName.orEmpty(),
            versionCode = summary?.versionCode.orEmpty(),
            sourcePath = sourceCopy.absolutePath,
            rootDir = prjDir,
            createdAt = System.currentTimeMillis(),
            entryCount = count
        )
    }

    fun listProjects(context: Context): List<ApkProject> {
        val root = projectsRoot(context)
        return root.listFiles()?.mapNotNull { dir ->
            val propFile = File(dir, "project.properties")
            if (!dir.isDirectory || !propFile.exists()) return@mapNotNull null
            val props = Properties().apply { propFile.inputStream().use { load(it) } }
            ApkProject(
                id = props.getProperty("id", dir.name),
                name = props.getProperty("name", dir.name),
                packageName = props.getProperty("packageName", ""),
                versionName = props.getProperty("versionName", ""),
                versionCode = props.getProperty("versionCode", ""),
                sourcePath = props.getProperty("sourcePath", File(dir, "source.apk").absolutePath),
                rootDir = dir,
                createdAt = props.getProperty("createdAt", "0").toLongOrNull() ?: 0L,
                entryCount = props.getProperty("entryCount", "0").toIntOrNull() ?: 0
            )
        }?.sortedByDescending { it.createdAt }.orEmpty()
    }

    fun deleteProject(project: ApkProject) {
        project.rootDir.deleteRecursively()
    }

    fun listDirectory(extractRoot: File, relPath: String): List<ApkEntryItem> {
        val target = if (relPath.isBlank()) extractRoot else File(extractRoot, relPath)
        if (!target.exists() || !target.isDirectory) return emptyList()
        return target.listFiles()?.map { file ->
            val itemRel = if (relPath.isBlank()) file.name else "$relPath/${file.name}"
            ApkEntryItem(
                path = itemRel,
                name = file.name,
                isDirectory = file.isDirectory,
                sizeBytes = if (file.isDirectory) (file.listFiles()?.size?.toLong() ?: 0L) else file.length(),
                compressedBytes = file.length()
            )
        }?.sortedWith(compareBy<ApkEntryItem> { !it.isDirectory }.thenBy { it.name.lowercase() }).orEmpty()
    }

    fun decompileAllDexToSmali(project: ApkProject): Map<String, Int> {
        val extractDir = File(project.rootDir, "files")
        val dexFiles = extractDir.listFiles()?.filter {
            it.isFile && it.name.startsWith("classes") && it.extension.equals("dex", true)
        }.orEmpty().sortedBy { it.name }
        val result = linkedMapOf<String, Int>()
        for (dex in dexFiles) {
            val smaliFolder = SmaliJavaEngine.smaliFolderNameForDex(dex.name)
            val count = SmaliJavaEngine.disassembleDexToSmaliDir(dex, File(extractDir, smaliFolder))
            result[smaliFolder] = count
        }
        return result
    }

    fun compileAllSmaliToDex(project: ApkProject): List<String> {
        val extractDir = File(project.rootDir, "files")
        val folders = SmaliJavaEngine.listSmaliFolders(extractDir)
        val built = mutableListOf<String>()
        for (summary in folders) {
            if (summary.smaliFileCount > 0) {
                SmaliJavaEngine.assembleSmaliDirToDex(
                    smaliDir = File(extractDir, summary.folderName),
                    outDexFile = File(extractDir, summary.targetDexName)
                )
                built.add(summary.targetDexName)
            }
        }
        return built
    }

    fun buildAndSignProject(
        context: Context,
        project: ApkProject,
        signApk: Boolean,
        compressNativeLibs: Boolean,
        outFileName: String
    ): File {
        val extractDir = File(project.rootDir, "files")
        // Apktool-style step: recompile any modified smali/ folders back into classes*.dex
        SmaliJavaEngine.listSmaliFolders(extractDir)
            .filter { it.hasPendingChanges && it.smaliFileCount > 0 }
            .forEach { summary ->
                SmaliJavaEngine.assembleSmaliDirToDex(
                    smaliDir = File(extractDir, summary.folderName),
                    outDexFile = File(extractDir, summary.targetDexName)
                )
            }

        val unsignedOut = File(context.cacheDir, "unsigned_${System.currentTimeMillis()}.apk")
        ZipOutputStream(FileOutputStream(unsignedOut)).use { zos ->
            packDirectory(extractDir, extractDir, zos, compressNativeLibs)
        }
        val finalOut = File(exportsRoot(context), outFileName)
        if (signApk) {
            ApkSignerEngine.signApk(unsignedOut, finalOut, keystoreRoot(context), compressNativeLibs)
            unsignedOut.delete()
        } else {
            unsignedOut.copyTo(finalOut, overwrite = true)
            unsignedOut.delete()
        }
        return finalOut
    }

    private fun packDirectory(
        root: File,
        current: File,
        zos: ZipOutputStream,
        compressNativeLibs: Boolean
    ) {
        val children = current.listFiles() ?: return
        for (child in children.sortedBy { it.name }) {
            val rel = child.relativeTo(root).invariantSeparatorsPath
            if (child.isDirectory) {
                val topDir = rel.substringBefore('/')
                if (topDir.equals("META-INF", true) || topDir == "smali" || topDir.startsWith("smali_classes")) {
                    continue
                }
                packDirectory(root, child, zos, compressNativeLibs)
            } else {
                if (rel.uppercase().startsWith("META-INF/")) continue
                val data = child.readBytes()
                val store = rel == "resources.arsc" || (!compressNativeLibs && rel.endsWith(".so"))
                val entry = ZipEntry(rel)
                if (store) {
                    entry.method = ZipEntry.STORED
                    entry.size = data.size.toLong()
                    entry.compressedSize = data.size.toLong()
                    val crc = CRC32().apply { update(data) }
                    entry.crc = crc.value
                }
                zos.putNextEntry(entry)
                zos.write(data)
                zos.closeEntry()
            }
        }
    }

    fun inspectSplitArchive(bundleFile: File): List<SplitPartInfo> {
        val parts = mutableListOf<SplitPartInfo>()
        ZipFile(bundleFile).use { zip ->
            val entries = zip.entries()
            while (entries.hasMoreElements()) {
                val e = entries.nextElement()
                if (!e.isDirectory && e.name.endsWith(".apk", ignoreCase = true)) {
                    val lower = e.name.lowercase()
                    val isBase = lower == "base.apk" || lower.endsWith("/base.apk") ||
                        (!lower.contains("split_config") && !lower.contains("config."))
                    parts.add(
                        SplitPartInfo(
                            entryName = e.name,
                            sizeBytes = e.size,
                            isBase = isBase,
                            selected = true
                        )
                    )
                }
            }
        }
        return parts.sortedWith(compareByDescending<SplitPartInfo> { it.isBase }.thenBy { it.entryName })
    }

    fun mergeSplitBundle(
        context: Context,
        bundleFile: File,
        selectedEntries: Set<String>,
        compressNativeLibs: Boolean,
        signOutput: Boolean
    ): File {
        val tempMerged = File(context.cacheDir, "merged_${System.currentTimeMillis()}.apk")
        val seenEntries = HashSet<String>()

        ZipFile(bundleFile).use { outerZip ->
            ZipOutputStream(FileOutputStream(tempMerged)).use { zos ->
                // Process base APKs first so base resources/manifest win on collision
                val orderedNames = selectedEntries.sortedWith(
                    compareByDescending<String> {
                        val l = it.lowercase()
                        l == "base.apk" || l.endsWith("/base.apk")
                    }.thenBy { it }
                )

                for (partName in orderedNames) {
                    val partEntry = outerZip.getEntry(partName) ?: continue
                    ZipInputStream(outerZip.getInputStream(partEntry)).use { innerZis ->
                        var entry = innerZis.nextEntry
                        while (entry != null) {
                            if (!entry.isDirectory && !entry.name.uppercase().startsWith("META-INF/")) {
                                if (seenEntries.add(entry.name)) {
                                    val data = innerZis.readBytes()
                                    val outEntry = ZipEntry(entry.name)
                                    val store = entry.name == "resources.arsc" ||
                                        (!compressNativeLibs && entry.name.endsWith(".so"))
                                    if (store) {
                                        outEntry.method = ZipEntry.STORED
                                        outEntry.size = data.size.toLong()
                                        outEntry.compressedSize = data.size.toLong()
                                        val crc = CRC32().apply { update(data) }
                                        outEntry.crc = crc.value
                                    }
                                    zos.putNextEntry(outEntry)
                                    zos.write(data)
                                    zos.closeEntry()
                                }
                            }
                            entry = innerZis.nextEntry
                        }
                    }
                }
            }
        }

        val outFile = File(exportsRoot(context), "${bundleFile.nameWithoutExtension}_universal.apk")
        if (signOutput) {
            ApkSignerEngine.signApk(tempMerged, outFile, keystoreRoot(context), compressNativeLibs)
            tempMerged.delete()
        } else {
            tempMerged.copyTo(outFile, overwrite = true)
            tempMerged.delete()
        }
        return outFile
    }

    fun calculateFolderSize(dir: File): Long {
        if (!dir.exists()) return 0L
        if (dir.isFile) return dir.length()
        return dir.listFiles()?.sumOf { calculateFolderSize(it) } ?: 0L
    }

    fun formatBytes(bytes: Long): String {
        if (bytes < 1024) return "$bytes B"
        val kb = bytes / 1024.0
        if (kb < 1024) return "${"%.1f".format(kb)} KB"
        val mb = kb / 1024.0
        return "${"%.2f".format(mb)} MB"
    }
}
