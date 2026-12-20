package com.example.engine

import org.json.JSONObject
import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertNotNull
import org.junit.Assert.assertNull
import org.junit.Assert.assertTrue
import org.junit.Test
import java.io.File
import java.nio.file.Files

class HybridPatchEngineTest {

    private fun newProjectRoot(): File {
        val root = Files.createTempDirectory("hybrid_patch_test_").toFile()
        File(root, "AndroidManifest.xml").writeText(
            """
            <?xml version="1.0" encoding="utf-8"?>
            <manifest xmlns:android="http://schemas.android.com/apk/res/android"
                package="com.demo.sample">
                <application android:label="SampleApp">
                    <activity android:name=".MainActivity" android:exported="true" />
                </application>
            </manifest>
            """.trimIndent()
        )
        File(root, "res/values").mkdirs()
        File(root, "res/values/strings.xml").writeText(
            """
            <?xml version="1.0" encoding="utf-8"?>
            <resources>
                <string name="app_name">SampleApp</string>
            </resources>
            """.trimIndent()
        )
        File(root, "smali/com/demo/sample").mkdirs()
        File(root, "smali/com/demo/sample/MainActivity.smali").writeText(
            """
            .class public Lcom/demo/sample/MainActivity;
            .super Landroid/app/Activity;
            .method public onCreate()V
                .locals 1
                return-void
            .end method
            """.trimIndent()
        )
        return root
    }

    @Test
    fun parseJson_extractsFencedAndInlineJson() {
        val fenced = """
            Penjelasan singkat:
            ```json
            {"version":1,"mode":"feature","summary":"ok","changes":[]}
            ```
        """.trimIndent()
        val j1 = HybridPatchParser.parseJson(fenced)
        assertEquals("feature", j1.getString("mode"))
        assertEquals("ok", j1.getString("summary"))

        val inline = "Hasilnya adalah {\"version\":1,\"mode\":\"explain\",\"summary\":\"x\"} selesai"
        val j2 = HybridPatchParser.parseJson(inline)
        assertEquals("explain", j2.getString("mode"))

        val code = HybridPatchParser.extractCodeBlock("```smali\n.class public LTest;\n```")
        assertEquals(".class public LTest;", code)
    }

    @Test
    fun planner_validManifestValuesAndSmali_succeedsWithDiff() {
        val root = newProjectRoot()
        try {
            val patch = JSONObject(
                """
                {
                  "version": 1,
                  "mode": "feature",
                  "summary": "Add camera perm, string & helper smali",
                  "changes": [
                    {
                      "op": "manifest_merge",
                      "permissions": ["android.permission.CAMERA"]
                    },
                    {
                      "op": "values_merge",
                      "entries": [{"type": "string", "name": "cam_title", "value": "Kamera"}]
                    },
                    {
                      "op": "smali_class",
                      "content": ".class public Lcom/demo/sample/CamHelper;\n.super Ljava/lang/Object;\n.method public static ok()V\n    .locals 0\n    return-void\n.end method\n"
                    }
                  ]
                }
                """.trimIndent()
            )
            val plan = HybridPatchPlanner.plan(root, patch)
            assertTrue("Expected valid plan, got errors=${plan.errors}", plan.isValid)
            assertEquals(3, plan.changes.size)
            assertTrue(plan.changes.any { it.relPath == "AndroidManifest.xml" })
            assertTrue(plan.changes.any { it.relPath == "res/values/strings.xml" })
            assertTrue(plan.changes.any { it.relPath == "smali/com/demo/sample/CamHelper.smali" && it.isNew })
            assertTrue(plan.changes.first().diffLines.any { it.kind == DiffKind.ADDED })
        } finally {
            root.deleteRecursively()
        }
    }

    @Test
    fun planner_rejectsTraversalProtectedPathsAndMalformedSmaliOrXxe() {
        val root = newProjectRoot()
        try {
            // 1. Path traversal
            val traversal = JSONObject(
                """{"version":1,"mode":"feature","changes":[{"op":"add_file","path":"../escape.txt","content":"bad"}]}"""
            )
            val plan1 = HybridPatchPlanner.plan(root, traversal)
            assertFalse(plan1.isValid)
            assertTrue(plan1.errors.isNotEmpty())

            // 2. Protected apktool.yml
            val protectedFile = JSONObject(
                """{"version":1,"mode":"feature","changes":[{"op":"add_file","path":"apktool.yml","content":"bad"}]}"""
            )
            val plan2 = HybridPatchPlanner.plan(root, protectedFile)
            assertFalse(plan2.isValid)

            // 3. Smali missing .locals and undefined :cond_missing label
            val badSmali = JSONObject(
                """
                {
                  "version": 1,
                  "mode": "fix",
                  "changes": [
                    {
                      "op": "smali_class",
                      "content": ".class public Lcom/demo/sample/Bad;\n.super Ljava/lang/Object;\n.method public go()V\n    goto :cond_missing\n.end method\n"
                    }
                  ]
                }
                """.trimIndent()
            )
            val plan3 = HybridPatchPlanner.plan(root, badSmali)
            assertFalse(plan3.isValid)
            assertTrue(plan3.errors.any { it.contains(".locals") || it.contains("label") })

            // 4. XML DOCTYPE (XXE protection)
            val xxeXml = JSONObject(
                """
                {
                  "version": 1,
                  "mode": "feature",
                  "changes": [
                    {
                      "op": "add_file",
                      "kind": "layout",
                      "name": "activity_xxe",
                      "content": "<?xml version=\"1.0\"?><!DOCTYPE foo [<!ENTITY xxe SYSTEM \"file:///etc/passwd\">]><LinearLayout/>"
                    }
                  ]
                }
                """.trimIndent()
            )
            val plan4 = HybridPatchPlanner.plan(root, xxeXml)
            assertFalse(plan4.isValid)
        } finally {
            root.deleteRecursively()
        }
    }

    @Test
    fun errorAnalyzer_locatesSmaliColonAndCouldNotSmali() {
        val root = newProjectRoot()
        try {
            val log = """
                Exception in thread "main" brut.androlib.AndrolibException: Could not smali file: com/demo/sample/MainActivity.smali
                smali/com/demo/sample/MainActivity.smali[4,5] Error for input '.locals'
                res/values/strings.xml:3: error: resource missing
            """.trimIndent()
            val locs = ApkErrorAnalyzer.locate(root, log)
            assertTrue(locs.any { it.file.name == "MainActivity.smali" && it.line == 4 })
            assertTrue(locs.any { it.file.name == "strings.xml" && it.line == 3 })
            val ctx = ApkErrorAnalyzer.buildContext(root, log)
            assertTrue(ctx.contains("FILE BERMASALAH"))
        } finally {
            root.deleteRecursively()
        }
    }

    @Test
    fun toolRegistry_blocksTraversalAndRunsReadOnlyTools() {
        val root = newProjectRoot()
        try {
            val registry = HybridToolRegistry(projectRoot = root)
            val listRes = registry.tryRun("""TOOL:{"name":"list_dir","args":{"relPath":""}}""")
            assertNotNull(listRes)
            assertTrue(listRes!!.contains("AndroidManifest.xml"))

            val grepRes = registry.tryRun("""TOOL:{"name":"grep","args":{"pattern":"SampleApp"}}""")
            assertNotNull(grepRes)
            assertTrue(grepRes!!.contains("strings.xml"))

            val blocked = registry.tryRun("""TOOL:{"name":"read_file","args":{"path":"../../etc/passwd"}}""")
            assertTrue(blocked!!.contains("di luar proyek") || blocked.contains("tidak ditemukan"))

            assertNull(registry.tryRun("Jawaban biasa tanpa tool"))
        } finally {
            root.deleteRecursively()
        }
    }
}
