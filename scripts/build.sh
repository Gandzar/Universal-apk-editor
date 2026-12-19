#!/usr/bin/env bash
# Build APK dari proyek apktool di ./app -> dist/app-release-ai-integrated.apk
# Tanpa secret: ditandatangani dengan keystore debug sementara.
# Dengan secret (rilis): KEYSTORE_B64, KEYSTORE_PASS, KEY_ALIAS, KEY_PASS.
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p build dist
rm -f build/*.apk

# Nama class berisi karakter Unicode (Arab). JVM di locale POSIX tidak bisa membaca nama file itu
# dan apktool diam-diam membuang class tsb (-> NoClassDefFoundError). Paksa UTF-8.
export LC_ALL=C.UTF-8 LANG=C.UTF-8
export JAVA_TOOL_OPTIONS="-Dfile.encoding=UTF-8 -Dsun.jnu.encoding=UTF-8"

# Guard: array literal harus string-array (bukan <array>), kalau tidak getStringArray() -> null -> crash di Settings.
bad=$(grep -l '<array name' app/res/values*/arrays.xml 2>/dev/null | while read f; do
  python3 - "$f" <<'PY'
import re,sys
t=open(sys.argv[1],encoding='utf-8').read()
for m in re.finditer(r'<array\s+name="([^"]+)">(.*?)</array>',t,re.S):
    if not re.search(r'<item>\s*@array/',m.group(2)): print(m.group(1))
PY
done)
[ -z "$bad" ] || { echo "ERROR: <array> literal harus <string-array>: $bad"; exit 1; }

echo "[1/4] apktool build (smali -> dex x4, resource -> arsc)"
apktool b -f -nc app -o build/unsigned.apk 2>&1 | grep -v "Invalid file name\|Picked up JAVA_TOOL_OPTIONS" || true
test -s build/unsigned.apk || { echo "Build gagal: unsigned.apk tidak terbentuk"; exit 1; }

echo "    verifikasi jumlah class (smali vs dex)"
rm -rf build/chk && mkdir -p build/chk && (cd build/chk && unzip -q ../unsigned.apk 'classes*.dex')
expected=$(find app/smali app/smali_classes* -name '*.smali' | wc -l)
got=0
for f in build/chk/classes*.dex; do got=$((got + $(baksmali list classes "$f" 2>/dev/null | wc -l))); done
echo "    class: smali=$expected dex=$got"
[ "$expected" -eq "$got" ] || { echo "ERROR: jumlah class di dex tidak sama dengan file smali"; exit 1; }

echo "[2/4] zipalign"
zipalign -f -p 4 build/unsigned.apk build/aligned.apk

echo "[3/4] signing"
if [ -n "${KEYSTORE_B64:-}" ]; then
  echo "$KEYSTORE_B64" | base64 -d > build/release.jks
  KS=build/release.jks; KP="$KEYSTORE_PASS"; KA="$KEY_ALIAS"; KKP="${KEY_PASS:-$KEYSTORE_PASS}"
else
  KS=build/debug.jks; KP=android; KA=aihybrid; KKP=android
  [ -f "$KS" ] || keytool -genkeypair -keystore "$KS" -storepass "$KP" -keypass "$KKP" -alias "$KA" \
      -keyalg RSA -keysize 2048 -validity 10000 -dname "CN=AI Hybrid Debug" >/dev/null 2>&1
fi
apksigner sign --ks "$KS" --ks-pass "pass:$KP" --key-pass "pass:$KKP" --ks-key-alias "$KA" \
  --out dist/app-release-ai-integrated.apk build/aligned.apk

echo "[4/4] verifikasi"
apksigner verify -v dist/app-release-ai-integrated.apk | head -3
aapt dump badging dist/app-release-ai-integrated.apk | grep -E "^package:|launchable-activity" || true
ls -la dist/app-release-ai-integrated.apk
