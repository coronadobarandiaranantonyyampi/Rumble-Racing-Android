#!/bin/bash
set -e
R="$(cd "$(dirname "$0")/.." && pwd)"
N="${ANDROID_NDK_HOME:-$ANDROID_SDK_ROOT/ndk/28.2.13676358}"
cmake -S "$R/vendor/wf/PS2Recomp" -B "$R/toolchain/b-android" -G "Unix Makefiles" \
  -DCMAKE_MAKE_PROGRAM="$N/prebuilt/linux-x86_64/bin/make" \
  -DCMAKE_TOOLCHAIN_FILE="$N/build/cmake/android.toolchain.cmake" \
  -DANDROID_ABI=armeabi-v7a -DANDROID_PLATFORM=android-26 \
  -DCMAKE_SHARED_LINKER_FLAGS="-Wl,-Bsymbolic" \
  -DANDROID_STL=c++_static \
  -DCMAKE_CXX_FLAGS="-ffp-contract=off -mtune=cortex-a53 -g0 -fno-stack-protector" \
  -DCMAKE_BUILD_TYPE=RelWithDebInfo \
  -DCMAKE_CXX_FLAGS_RELWITHDEBINFO="-O2 -DNDEBUG" \
  -DCMAKE_C_FLAGS_RELWITHDEBINFO="-O2 -DNDEBUG" \
  -DPS2X_ENABLE_SCCACHE=OFF -DPS2X_ENABLE_DILIGENT_GS=ON \
  -DPS2X_ENABLE_DEBUG_UI=OFF -DPS2X_ENABLE_FFMPEG=OFF \
  -DPS2X_ENABLE_RUNTIME_LOGS=ON -DDILIGENT_NO_OPENGL=ON \
  -DCMAKE_POLICY_VERSION_MINIMUM=3.10 \
  -DFETCHCONTENT_FULLY_DISCONNECTED=OFF \
  -DFETCHCONTENT_SOURCE_DIR_SSE2NEON="$R/android/shim" \
  -DPS2X_DEFAULT_BOOT_ELF=/storage/emulated/0/RumbleRacing/disc/SLUS_201.74
echo "EXIT $?"