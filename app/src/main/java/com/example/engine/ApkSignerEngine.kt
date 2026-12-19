package com.example.engine

import java.io.ByteArrayInputStream
import java.io.ByteArrayOutputStream
import java.io.File
import java.io.FileOutputStream
import java.math.BigInteger
import java.nio.ByteBuffer
import java.nio.ByteOrder
import java.nio.charset.StandardCharsets
import java.security.KeyFactory
import java.security.KeyPair
import java.security.KeyPairGenerator
import java.security.MessageDigest
import java.security.PrivateKey
import java.security.Signature
import java.security.cert.CertificateFactory
import java.security.cert.X509Certificate
import java.security.spec.PKCS8EncodedKeySpec
import java.util.Base64
import java.util.Date
import java.util.jar.Attributes
import java.util.jar.Manifest
import java.util.zip.CRC32
import java.util.zip.ZipEntry
import java.util.zip.ZipFile
import java.util.zip.ZipOutputStream

data class ApkCertificateInfo(
    val entryName: String,
    val subject: String,
    val issuer: String,
    val serialHex: String,
    val validFrom: String,
    val validTo: String,
    val sigAlgName: String,
    val sha256: String,
    val sha1: String,
    val md5: String
)

data class ApkSignatureReport(
    val fileName: String,
    val hasV1Signature: Boolean,
    val hasV2OrV3Block: Boolean,
    val manifestEntryCount: Int,
    val certificates: List<ApkCertificateInfo>,
    val notes: List<String>
)

object ApkSignerEngine {
    private val APK_SIG_BLOCK_MAGIC = "APK Sig Block 42".toByteArray(StandardCharsets.US_ASCII)

    fun verifyApk(apkFile: File): ApkSignatureReport {
        val notes = mutableListOf<String>()
        val certs = mutableListOf<ApkCertificateInfo>()
        var hasV1 = false
        var manifestCount = 0

        ZipFile(apkFile).use { zip ->
            val entries = zip.entries().toList()
            val manifestEntry = zip.getEntry("META-INF/MANIFEST.MF")
            if (manifestEntry != null) {
                val mf = Manifest(zip.getInputStream(manifestEntry))
                manifestCount = mf.entries.size
            }

            val sfEntries = entries.filter {
                val u = it.name.uppercase()
                u.startsWith("META-INF/") && u.endsWith(".SF")
            }
            val certEntries = entries.filter {
                val u = it.name.uppercase()
                u.startsWith("META-INF/") && (u.endsWith(".RSA") || u.endsWith(".DSA") || u.endsWith(".EC"))
            }
            hasV1 = sfEntries.isNotEmpty() && certEntries.isNotEmpty()

            val cf = CertificateFactory.getInstance("X.509")
            for (ce in certEntries) {
                val raw = zip.getInputStream(ce).readBytes()
                try {
                    val parsed = cf.generateCertificates(ByteArrayInputStream(raw))
                    for (c in parsed) {
                        val x509 = c as? X509Certificate ?: continue
                        val encoded = x509.encoded
                        certs.add(
                            ApkCertificateInfo(
                                entryName = ce.name,
                                subject = x509.subjectX500Principal.name,
                                issuer = x509.issuerX500Principal.name,
                                serialHex = x509.serialNumber.toString(16).uppercase(),
                                validFrom = x509.notBefore.toString(),
                                validTo = x509.notAfter.toString(),
                                sigAlgName = x509.sigAlgName,
                                sha256 = digestHex(encoded, "SHA-256"),
                                sha1 = digestHex(encoded, "SHA-1"),
                                md5 = digestHex(encoded, "MD5")
                            )
                        )
                    }
                } catch (e: Exception) {
                    notes.add("Failed to parse ${ce.name}: ${e.message}")
                }
            }
        }

        val hasV2Block = detectApkSigningBlock(apkFile)
        if (!hasV1 && !hasV2Block) {
            notes.add("No v1 JAR signature or v2/v3 APK Signing Block detected.")
        }
        if (hasV2Block && !hasV1) {
            notes.add("Uses APK Signature Scheme v2/v3 (binary signing block present).")
        }

        return ApkSignatureReport(
            fileName = apkFile.name,
            hasV1Signature = hasV1,
            hasV2OrV3Block = hasV2Block,
            manifestEntryCount = manifestCount,
            certificates = certs,
            notes = notes
        )
    }

    private fun detectApkSigningBlock(apkFile: File): Boolean {
        val len = apkFile.length()
        if (len < 64) return false
        val scanSize = minOf(len, 1024L * 512L).toInt()
        val tail = ByteArray(scanSize)
        apkFile.inputStream().use { ins ->
            if (len > scanSize) ins.skip(len - scanSize)
            var readTotal = 0
            while (readTotal < scanSize) {
                val r = ins.read(tail, readTotal, scanSize - readTotal)
                if (r <= 0) break
                readTotal += r
            }
        }
        // Search for magic "APK Sig Block 42"
        outer@ for (i in 0..(tail.size - APK_SIG_BLOCK_MAGIC.size)) {
            for (j in APK_SIG_BLOCK_MAGIC.indices) {
                if (tail[i + j] != APK_SIG_BLOCK_MAGIC[j]) continue@outer
            }
            return true
        }
        return false
    }

    fun signApk(
        inputApk: File,
        outputApk: File,
        keyStoreDir: File,
        compressNativeLibs: Boolean = false
    ) {
        val (privateKey, certDer) = getOrCreateSigningIdentity(keyStoreDir)
        val manifestSb = StringBuilder()
        manifestSb.append("Manifest-Version: 1.0\r\n")
        manifestSb.append("Created-By: APK Editor Master\r\n\r\n")

        val sfEntriesSb = StringBuilder()
        val sha256 = MessageDigest.getInstance("SHA-256")
        val encoder = Base64.getEncoder()

        outputApk.parentFile?.mkdirs()
        ZipFile(inputApk).use { zipIn ->
            ZipOutputStream(FileOutputStream(outputApk)).use { zos ->
                val entries = zipIn.entries().toList().filter {
                    val u = it.name.uppercase()
                    !u.startsWith("META-INF/")
                }

                for (entry in entries) {
                    if (entry.isDirectory) continue
                    val data = zipIn.getInputStream(entry).readBytes()
                    val digest = encoder.encodeToString(sha256.digest(data))

                    val entryBlock = StringBuilder()
                    entryBlock.append("Name: ").append(entry.name).append("\r\n")
                    entryBlock.append("SHA-256-Digest: ").append(digest).append("\r\n\r\n")
                    manifestSb.append(entryBlock)

                    val entryBlockHash = encoder.encodeToString(
                        sha256.digest(entryBlock.toString().toByteArray(StandardCharsets.UTF_8))
                    )
                    sfEntriesSb.append("Name: ").append(entry.name).append("\r\n")
                    sfEntriesSb.append("SHA-256-Digest: ").append(entryBlockHash).append("\r\n\r\n")

                    val storeUncompressed = entry.name == "resources.arsc" ||
                        (!compressNativeLibs && entry.name.endsWith(".so"))
                    val outEntry = ZipEntry(entry.name)
                    if (storeUncompressed) {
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

                val manifestBytes = manifestSb.toString().toByteArray(StandardCharsets.UTF_8)
                val manifestDigest = encoder.encodeToString(sha256.digest(manifestBytes))
                val sfSb = StringBuilder()
                sfSb.append("Signature-Version: 1.0\r\n")
                sfSb.append("Created-By: APK Editor Master\r\n")
                sfSb.append("SHA-256-Digest-Manifest: ").append(manifestDigest).append("\r\n\r\n")
                sfSb.append(sfEntriesSb)
                val sfBytes = sfSb.toString().toByteArray(StandardCharsets.UTF_8)

                val sig = Signature.getInstance("SHA256withRSA")
                sig.initSign(privateKey)
                sig.update(sfBytes)
                val rawSignature = sig.sign()
                val pkcs7Der = buildPkcs7SignedData(certDer, rawSignature)

                writeZipBytes(zos, "META-INF/MANIFEST.MF", manifestBytes)
                writeZipBytes(zos, "META-INF/CERT.SF", sfBytes)
                writeZipBytes(zos, "META-INF/CERT.RSA", pkcs7Der)
            }
        }
    }

    private fun writeZipBytes(zos: ZipOutputStream, name: String, data: ByteArray) {
        zos.putNextEntry(ZipEntry(name))
        zos.write(data)
        zos.closeEntry()
    }

    private fun getOrCreateSigningIdentity(dir: File): Pair<PrivateKey, ByteArray> {
        dir.mkdirs()
        val keyFile = File(dir, "test_rsa.pk8")
        val certFile = File(dir, "test_cert.der")
        if (keyFile.exists() && certFile.exists()) {
            val privSpec = PKCS8EncodedKeySpec(keyFile.readBytes())
            val priv = KeyFactory.getInstance("RSA").generatePrivate(privSpec)
            return priv to certFile.readBytes()
        }
        val kpg = KeyPairGenerator.getInstance("RSA")
        kpg.initialize(2048)
        val kp = kpg.generateKeyPair()
        val certDer = generateSelfSignedX509(kp)
        keyFile.writeBytes(kp.private.encoded)
        certFile.writeBytes(certDer)
        return kp.private to certDer
    }

    // Minimal valid DER-encoded X.509 v3 self-signed certificate (SHA256withRSA)
    private fun generateSelfSignedX509(kp: KeyPair): ByteArray {
        val serial = derInteger(BigInteger.valueOf(System.currentTimeMillis() and 0x7FFFFFFFL))
        val sigAlg = derSequence(
            derOid(intArrayOf(1, 2, 840, 113549, 1, 1, 11)), // sha256WithRSAEncryption
            derNull()
        )
        val cnAttr = derSet(
            derSequence(
                derOid(intArrayOf(2, 5, 4, 3)), // commonName
                derUtf8String("APK Editor Master Test Key")
            )
        )
        val name = derSequence(cnAttr)
        val now = Date()
        val later = Date(now.time + 3650L * 24L * 3600L * 1000L)
        val validity = derSequence(derUtcTime(now), derUtcTime(later))
        val spki = kp.public.encoded

        val version = derTagged(0, derInteger(BigInteger.valueOf(2)))
        val tbsCert = derSequence(version, serial, sigAlg, name, validity, name, spki)

        val signer = Signature.getInstance("SHA256withRSA")
        signer.initSign(kp.private)
        signer.update(tbsCert)
        val sigBytes = signer.sign()
        val sigBitString = derBitString(sigBytes)
        return derSequence(tbsCert, sigAlg, sigBitString)
    }

    // Builds PKCS#7 ContentInfo -> SignedData containing cert + SignerInfo for CERT.SF
    private fun buildPkcs7SignedData(certDer: ByteArray, signatureBytes: ByteArray): ByteArray {
        val cf = CertificateFactory.getInstance("X.509")
        val x509 = cf.generateCertificate(ByteArrayInputStream(certDer)) as X509Certificate
        val issuerDer = x509.issuerX500Principal.encoded
        val serialDer = derInteger(x509.serialNumber)

        val sha256AlgId = derSequence(derOid(intArrayOf(2, 16, 840, 1, 101, 3, 4, 2, 1)), derNull())
        val rsaAlgId = derSequence(derOid(intArrayOf(1, 2, 840, 113549, 1, 1, 1)), derNull())

        val signerInfo = derSequence(
            derInteger(BigInteger.ONE),
            derSequence(issuerDer, serialDer),
            sha256AlgId,
            rsaAlgId,
            derOctetString(signatureBytes)
        )

        val signedData = derSequence(
            derInteger(BigInteger.ONE),
            derSet(sha256AlgId),
            derSequence(derOid(intArrayOf(1, 2, 840, 113549, 1, 7, 1))), // id-data
            derTagged(0, certDer),
            derSet(signerInfo)
        )

        return derSequence(
            derOid(intArrayOf(1, 2, 840, 113549, 1, 7, 2)), // id-signedData
            derTagged(0, signedData)
        )
    }

    private fun derTag(tag: Int, content: ByteArray): ByteArray {
        val out = ByteArrayOutputStream()
        out.write(tag)
        val len = content.size
        when {
            len < 128 -> out.write(len)
            len < 256 -> {
                out.write(0x81)
                out.write(len)
            }
            len < 65536 -> {
                out.write(0x82)
                out.write(len shr 8)
                out.write(len and 0xFF)
            }
            else -> {
                out.write(0x83)
                out.write((len shr 16) and 0xFF)
                out.write((len shr 8) and 0xFF)
                out.write(len and 0xFF)
            }
        }
        out.write(content)
        return out.toByteArray()
    }

    private fun concat(vararg parts: ByteArray): ByteArray {
        val out = ByteArrayOutputStream()
        parts.forEach { out.write(it) }
        return out.toByteArray()
    }

    private fun derSequence(vararg items: ByteArray) = derTag(0x30, concat(*items))
    private fun derSet(vararg items: ByteArray) = derTag(0x31, concat(*items))
    private fun derTagged(num: Int, content: ByteArray) = derTag(0xA0 or num, content)
    private fun derInteger(v: BigInteger) = derTag(0x02, v.toByteArray())
    private fun derOctetString(b: ByteArray) = derTag(0x04, b)
    private fun derNull() = byteArrayOf(0x05, 0x00)
    private fun derUtf8String(s: String) = derTag(0x0C, s.toByteArray(StandardCharsets.UTF_8))
    private fun derBitString(b: ByteArray): ByteArray {
        val body = ByteArray(b.size + 1)
        body[0] = 0
        System.arraycopy(b, 0, body, 1, b.size)
        return derTag(0x03, body)
    }

    private fun derUtcTime(date: Date): ByteArray {
        val fmt = java.text.SimpleDateFormat("yyMMddHHmmss'Z'", java.util.Locale.US).apply {
            timeZone = java.util.TimeZone.getTimeZone("UTC")
        }
        return derTag(0x17, fmt.format(date).toByteArray(StandardCharsets.US_ASCII))
    }

    private fun derOid(arcs: IntArray): ByteArray {
        val out = ByteArrayOutputStream()
        out.write(arcs[0] * 40 + arcs[1])
        for (i in 2 until arcs.size) {
            var v = arcs[i]
            val stack = ArrayDeque<Int>()
            stack.addFirst(v and 0x7F)
            v = v ushr 7
            while (v > 0) {
                stack.addFirst((v and 0x7F) or 0x80)
                v = v ushr 7
            }
            while (stack.isNotEmpty()) out.write(stack.removeFirst())
        }
        return derTag(0x06, out.toByteArray())
    }

    private fun digestHex(data: ByteArray, algo: String): String =
        MessageDigest.getInstance(algo).digest(data).joinToString(":") { "%02X".format(it) }
}
