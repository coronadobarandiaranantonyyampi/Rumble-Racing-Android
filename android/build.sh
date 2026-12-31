#!/bin/bash
set -e
R="$(cd "$(dirname "$0")/.." && pwd)"
N="${ANDROID_NDK_HOME:-$ANDROID_SDK_ROOT/ndk/28.2.13676358}"
TARGET="${1:-ps2EntryRunner}"
"$N/prebuilt/linux-x86_64/bin/make" -C "$R/toolchain/b-android" -j4 -k "$TARGET"
echo "EXIT $?"