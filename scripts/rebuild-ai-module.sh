#!/usr/bin/env bash
# Kompilasi ulang ai-module/src (Java) -> dex -> smali, lalu timpa app/smali_classes4.
# Jalankan hanya setelah mengubah Java di ai-module/. Butuh: openjdk-17+ , android-sdk-platform-23, dalvik-exchange, libsmali-java
set -euo pipefail
cd "$(dirname "$0")/.."
AJ=${ANDROID_JAR:-/usr/lib/android-sdk/platforms/android-23/android.jar}
rm -rf build/ai && mkdir -p build/ai/classes
javac --release 8 -Xlint:-options -cp "$AJ" -d build/ai/classes $(find ai-module/src -name '*.java')
dalvik-exchange --dex --output=build/ai/ai.dex build/ai/classes
rm -rf app/smali_classes4
baksmali d build/ai/ai.dex -o app/smali_classes4
echo "OK: $(find app/smali_classes4 -name '*.smali' | wc -l) file smali ditulis ke app/smali_classes4"
