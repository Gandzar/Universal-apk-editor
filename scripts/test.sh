#!/usr/bin/env bash
# Uji logika modul AI (scanner, analisis error, patch planner/applier) di JVM terhadap salinan proyek nyata.
set -euo pipefail
cd "$(dirname "$0")/.."
AJ=${ANDROID_JAR:-/usr/lib/android-sdk/platforms/android-23/android.jar}
JSON=${JSON_JAR:-/usr/share/java/json-latest.jar}
W=$(mktemp -d); rm -rf build/test && mkdir -p build/test/classes build/test/t
cp -r app "$W/proj"
javac --release 8 -Xlint:-options -cp "$AJ" -d build/test/classes $(find ai-module/src -name '*.java')
javac -cp "build/test/classes:$JSON" -d build/test/t tests/T.java tests/ModelSyncTest.java
java -Dwork="$W" -cp "build/test/t:build/test/classes:$JSON" T
java -cp "build/test/t:build/test/classes:$JSON" ModelSyncTest
