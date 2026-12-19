package com.example.engine

import com.android.tools.smali.baksmali.Adaptors.ClassDefinition
import com.android.tools.smali.baksmali.Baksmali
import com.android.tools.smali.baksmali.BaksmaliOptions
import com.android.tools.smali.baksmali.formatter.BaksmaliWriter
import com.android.tools.smali.dexlib2.DexFileFactory
import com.android.tools.smali.dexlib2.Opcodes
import com.android.tools.smali.dexlib2.dexbacked.DexBackedDexFile
import com.android.tools.smali.dexlib2.iface.ClassDef
import com.android.tools.smali.smali.Smali
import com.android.tools.smali.smali.SmaliOptions
import java.io.ByteArrayInputStream
import java.io.File
import java.io.StringWriter
import java.nio.charset.StandardCharsets

data class DexClassEntry(
    val descriptor: String,
    val dotName: String,
    val simpleName: String,
    val packageName: String,
    val superclass: String,
    val methodCount: Int,
    val fieldCount: Int
)

data class SmaliFolderSummary(
    val folderName: String,
    val targetDexName: String,
    val smaliFileCount: Int,
    val hasPendingChanges: Boolean
)

data class SmaliDirectoryEntry(
    val name: String,
    val fullPath: String,
    val isDirectory: Boolean,
    val childDirCount: Int = 0,
    val childFileCount: Int = 0,
    val classEntry: DexClassEntry? = null
)

object SmaliJavaEngine {

    fun loadDexClasses(dexBytes: ByteArray): List<DexClassEntry> {
        val dex = DexBackedDexFile.fromInputStream(Opcodes.getDefault(), ByteArrayInputStream(dexBytes))
        return dex.classes.map { cls ->
            val dot = DexJavaDecompiler.descriptorToDotName(cls.type)
            DexClassEntry(
                descriptor = cls.type,
                dotName = dot,
                simpleName = dot.substringAfterLast('.'),
                packageName = dot.substringBeforeLast('.', ""),
                superclass = cls.superclass?.let { DexJavaDecompiler.descriptorToDotName(it) }.orEmpty(),
                methodCount = cls.methods.count(),
                fieldCount = cls.fields.count()
            )
        }.sortedBy { it.dotName }
    }

    fun decompileDexClassToSmali(dexBytes: ByteArray, classDescriptor: String): String {
        val dex = DexBackedDexFile.fromInputStream(Opcodes.getDefault(), ByteArrayInputStream(dexBytes))
        val classDef = findClass(dex.classes, classDescriptor)
            ?: throw IllegalArgumentException("Class $classDescriptor not found in DEX.")
        return classDefToSmali(classDef)
    }

    fun decompileDexClassToJava(dexBytes: ByteArray, classDescriptor: String): String {
        val dex = DexBackedDexFile.fromInputStream(Opcodes.getDefault(), ByteArrayInputStream(dexBytes))
        val classDef = findClass(dex.classes, classDescriptor)
            ?: throw IllegalArgumentException("Class $classDescriptor not found in DEX.")
        return DexJavaDecompiler.decompileClass(classDef)
    }

    fun decompileSmaliTextToJava(smaliText: String, cacheDir: File): String {
        val workDir = File(cacheDir, "smali_preview_${System.currentTimeMillis()}").apply { mkdirs() }
        return try {
            val smaliFile = File(workDir, "PreviewClass.smali")
            smaliFile.writeText(smaliText, StandardCharsets.UTF_8)
            val outDex = File(workDir, "preview.dex")
            val opts = SmaliOptions().apply {
                apiLevel = 30
                outputDexFile = outDex.absolutePath
                jobs = 1
                verboseErrors = false
            }
            val ok = Smali.assemble(opts, listOf(smaliFile.absolutePath))
            if (!ok || !outDex.exists()) {
                throw IllegalStateException("Smali syntax error while compiling preview for Java decompiler.")
            }
            val dex = DexBackedDexFile.fromInputStream(
                Opcodes.getDefault(),
                ByteArrayInputStream(outDex.readBytes())
            )
            val firstClass = dex.classes.firstOrNull()
                ?: throw IllegalStateException("No class produced from Smali file.")
            DexJavaDecompiler.decompileClass(firstClass)
        } finally {
            workDir.deleteRecursively()
        }
    }

    fun disassembleDexToSmaliDir(dexFile: File, outDir: File, apiLevel: Int = 30): Int {
        if (!dexFile.exists()) error("DEX file not found: ${dexFile.name}")
        if (outDir.exists()) outDir.deleteRecursively()
        outDir.mkdirs()

        val loaded = DexFileFactory.loadDexFile(dexFile, Opcodes.forApi(apiLevel))
        val options = BaksmaliOptions().apply {
            this.apiLevel = apiLevel
            debugInfo = true
            parameterRegisters = true
            localsDirective = true
            sequentialLabels = true
            codeOffsets = false
            implicitReferences = false
        }
        val jobs = Runtime.getRuntime().availableProcessors().coerceIn(1, 3)
        val ok = Baksmali.disassembleDexFile(loaded, outDir, jobs, options)
        if (!ok) error("Baksmali failed while disassembling ${dexFile.name}")
        return outDir.walkTopDown().count { it.isFile && it.extension.equals("smali", true) }
    }

    fun assembleSmaliDirToDex(smaliDir: File, outDexFile: File, apiLevel: Int = 30): File {
        if (!smaliDir.exists() || !smaliDir.isDirectory) {
            error("Smali directory not found: ${smaliDir.name}")
        }
        val tempOut = File(outDexFile.parentFile, "${outDexFile.name}.tmp")
        tempOut.delete()

        val opts = SmaliOptions().apply {
            this.apiLevel = apiLevel
            outputDexFile = tempOut.absolutePath
            jobs = Runtime.getRuntime().availableProcessors().coerceIn(1, 3)
            verboseErrors = false
        }
        val ok = Smali.assemble(opts, listOf(smaliDir.absolutePath))
        if (!ok || !tempOut.exists()) {
            tempOut.delete()
            error("Smali compiler failed on ${smaliDir.name}. Check Smali syntax/registers.")
        }
        tempOut.copyTo(outDexFile, overwrite = true)
        tempOut.delete()
        return outDexFile
    }

    fun listSmaliFolders(filesRoot: File): List<SmaliFolderSummary> {
        if (!filesRoot.exists()) return emptyList()
        val dirs = filesRoot.listFiles()?.filter {
            it.isDirectory && (it.name == "smali" || it.name.startsWith("smali_classes"))
        }.orEmpty().sortedBy {
            if (it.name == "smali") 1
            else it.name.removePrefix("smali_classes").toIntOrNull() ?: 99
        }
        return dirs.map { dir ->
            val dexName = if (dir.name == "smali") "classes.dex"
            else "classes${dir.name.removePrefix("smali_classes")}.dex"
            val dexFile = File(filesRoot, dexName)
            var count = 0
            var latestSmaliTs = 0L
            dir.walkTopDown().forEach { f ->
                if (f.isFile && f.extension.equals("smali", true)) {
                    count++
                    if (f.lastModified() > latestSmaliTs) latestSmaliTs = f.lastModified()
                }
            }
            val pending = !dexFile.exists() || latestSmaliTs > dexFile.lastModified()
            SmaliFolderSummary(
                folderName = dir.name,
                targetDexName = dexName,
                smaliFileCount = count,
                hasPendingChanges = pending
            )
        }
    }

    fun smaliFolderNameForDex(dexName: String): String {
        if (dexName == "classes.dex") return "smali"
        val num = dexName.removePrefix("classes").removeSuffix(".dex")
        return if (num.isBlank()) "smali" else "smali_classes$num"
    }

    fun classDescriptorToSmaliRelPath(dexName: String, descriptor: String): String {
        val folder = smaliFolderNameForDex(dexName)
        val inner = descriptor.removePrefix("L").removeSuffix(";")
        return "$folder/$inner.smali"
    }

    fun listVirtualDirectory(
        classes: List<DexClassEntry>,
        currentDir: String
    ): List<SmaliDirectoryEntry> {
        val clean = currentDir.trim('/').let { if (it.isEmpty()) "" else "$it/" }
        val dirFileCounts = linkedMapOf<String, Int>()
        val dirSubDirs = linkedMapOf<String, MutableSet<String>>()
        val files = mutableListOf<SmaliDirectoryEntry>()

        for (cls in classes) {
            val rel = cls.descriptor.removePrefix("L").removeSuffix(";")
            if (clean.isNotEmpty() && !rel.startsWith(clean)) continue
            val remainder = rel.removePrefix(clean)
            if (remainder.isEmpty()) continue
            val slashIdx = remainder.indexOf('/')
            if (slashIdx >= 0) {
                val dirName = remainder.substring(0, slashIdx)
                dirFileCounts[dirName] = (dirFileCounts[dirName] ?: 0) + 1
                val nested = remainder.substring(slashIdx + 1)
                val nestedSlash = nested.indexOf('/')
                if (nestedSlash >= 0) {
                    val subDirName = nested.substring(0, nestedSlash)
                    dirSubDirs.getOrPut(dirName) { linkedSetOf() }.add(subDirName)
                }
            } else {
                files.add(
                    SmaliDirectoryEntry(
                        name = remainder,
                        fullPath = rel,
                        isDirectory = false,
                        classEntry = cls
                    )
                )
            }
        }

        val dirs = dirFileCounts.keys.sortedBy { it.lowercase() }.map { dirName ->
            SmaliDirectoryEntry(
                name = dirName,
                fullPath = "$clean$dirName",
                isDirectory = true,
                childDirCount = dirSubDirs[dirName]?.size ?: 0,
                childFileCount = dirFileCounts[dirName] ?: 0
            )
        }
        return dirs + files.sortedBy { it.name.lowercase() }
    }

    private fun findClass(classes: Set<ClassDef>, descriptor: String): ClassDef? {
        return classes.firstOrNull { it.type == descriptor }
            ?: classes.firstOrNull { DexJavaDecompiler.descriptorToDotName(it.type) == descriptor }
    }

    private fun classDefToSmali(classDef: ClassDef): String {
        val options = BaksmaliOptions().apply {
            apiLevel = 30
            debugInfo = true
            parameterRegisters = true
            localsDirective = true
            sequentialLabels = true
        }
        val sw = StringWriter()
        val bw = BaksmaliWriter(sw)
        ClassDefinition(options, classDef).writeTo(bw)
        bw.flush()
        return sw.toString()
    }
}
