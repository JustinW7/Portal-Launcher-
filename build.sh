#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export ANDROID_HOME="${ANDROID_HOME:-$HOME/Android/Sdk}"
export ANDROID_SDK_ROOT="$ANDROID_HOME"
GRADLE="${GRADLE_BIN:-$(find "$HOME/.gradle/wrapper/dists" -path '*/gradle-8.13/bin/gradle' -type f -print -quit 2>/dev/null || true)}"
if [[ -z "$GRADLE" ]]; then echo 'Set GRADLE_BIN to your Gradle 8.13 executable.'; exit 1; fi
"$GRADLE" assembleDebug "$@"
cp app/build/outputs/apk/debug/app-debug.apk "$HOME/Downloads/Portal_v8.apk"
echo "APK: $HOME/Downloads/Portal_v8.apk"
