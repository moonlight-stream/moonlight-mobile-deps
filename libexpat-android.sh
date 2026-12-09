#!/bin/bash
set -e

ANDROID_NDK_ROOT=${ANDROID_NDK_ROOT:-${ANDROID_NDK_HOME:-$NDK}}
ANDROID_API_TARGET=21
PARALLEL_JOBS=$(nproc)

pushd libexpat

rm -rf ./android ./build-android

for ABI in armeabi-v7a arm64-v8a x86 x86_64; do
    cmake -S expat -B build-android/$ABI \
        -DCMAKE_TOOLCHAIN_FILE="$ANDROID_NDK_ROOT/build/cmake/android.toolchain.cmake" \
        -DANDROID_ABI="$ABI" \
        -DANDROID_PLATFORM="android-$ANDROID_API_TARGET" \
        -DCMAKE_BUILD_TYPE=Release \
        -DCMAKE_INSTALL_PREFIX="$PWD/android/$ABI" \
        -DCMAKE_INSTALL_LIBDIR=lib \
        -DCMAKE_POSITION_INDEPENDENT_CODE=ON \
        -DEXPAT_SHARED_LIBS=OFF \
        -DEXPAT_BUILD_TOOLS=OFF \
        -DEXPAT_BUILD_EXAMPLES=OFF \
        -DEXPAT_BUILD_TESTS=OFF \
        -DEXPAT_BUILD_DOCS=OFF \
        -DEXPAT_BUILD_PKGCONFIG=OFF
    cmake --build build-android/$ABI -j$PARALLEL_JOBS
    cmake --install build-android/$ABI
done

rm -rf ./build-android

popd
