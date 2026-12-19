# APK Editor Master

A native Kotlin & Jetpack Compose rewrite of **APK-EDITOR-universal**, featuring a Material 3 workbench for inspecting, editing, converting, and signing Android packages.

## Features
- **APK Workspace**: Unpack APKs from storage, installed apps, or the current app into persistent workspaces; browse directories, edit XML/text/Smali files, replace assets, inspect decoded `AndroidManifest.xml`, edit `resources.arsc` strings, and rebuild/sign APKs.
- **Sign & Verify APK**: Inspect JAR v1 certificates (Subject, Issuer, SHA-256/SHA-1/MD5) and detect APK Signature Scheme v2/v3 blocks, or sign APKs with a built-in RSA-2048 JAR v1 test signature.
- **ARSC Resource Editor**: Parse compiled `resources.arsc` tables and edit global string pool entries in place.
- **AXML Manifest Viewer**: Decode binary `AndroidManifest.xml` and compiled layout XML into formatted text.
- **Split APK Converter (AntiSplit)**: Inspect `.apks`, `.apkm`, and `.xapk` bundles and merge selected split APKs into a universal `.apk`.
- **SO / ELF Editor**: Parse ELF32/ELF64 headers and sections and patch null-terminated native strings in place.
- **DEX & String Tools**: Inspect `classes.dex` headers, Adler32/SHA-1 integrity, class descriptors, and strings, plus an XOR + Base64 string obfuscation workbench.
- **SQLite DB Editor**: Browse tables, run custom SQL queries, and edit or delete records in `.db`/`.sqlite` files.
- **Smali Color Converter & Patch Studio**: Two-way ARGB/Hex/Smali constant conversion and reusable Smali/Toast patch templates.
