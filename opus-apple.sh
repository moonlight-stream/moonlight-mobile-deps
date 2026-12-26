#!/bin/bash
set -e

# $1 - Architecture
# $2 - SDK name (iphoneos/iphonesimulator/appletvos/appletvsimulator)
# $3 - OS name (ios/ios-simulator/tvos/tvos-simulator)

OS_MIN="${OS_MIN:-17.0}"
export SDKROOT=$(xcrun --sdk $2 --show-sdk-path)
export LIBRARY_PATH="$LIBRARY_PATH:$SDKROOT/usr/lib"

case "$1" in
    arm64)
        CMAKE_PROCESSOR="aarch64"
        ;;
    *)
        CMAKE_PROCESSOR="$1"
        ;;
esac

# Build Opus
rm -rf build/opus_build_$3_$1 build/opus_$3_$1
cmake -S opus -B build/opus_build_$3_$1 \
    -DCMAKE_SYSTEM_NAME=Darwin \
    -DCMAKE_SYSTEM_PROCESSOR="$CMAKE_PROCESSOR" \
    -DCMAKE_OSX_ARCHITECTURES=$1 \
    -DCMAKE_OSX_SYSROOT="$SDKROOT" \
    -DCMAKE_OSX_DEPLOYMENT_TARGET="" \
    -DCMAKE_C_FLAGS="-g -m$3-version-min=$OS_MIN --target=$1-apple-$3" \
    -DCMAKE_EXE_LINKER_FLAGS="-m$3-version-min=$OS_MIN --target=$1-apple-$3" \
    -DCMAKE_BUILD_TYPE=Release \
    -DCMAKE_INSTALL_PREFIX="$PWD/build/opus_$3_$1" \
    -DCMAKE_INSTALL_LIBDIR=lib \
    -DCMAKE_POSITION_INDEPENDENT_CODE=ON \
    -DOPUS_BUILD_SHARED_LIBRARY=OFF \
    -DOPUS_BUILD_PROGRAMS=OFF \
    -DOPUS_BUILD_TESTING=OFF \
    -DOPUS_FLOAT_APPROX=ON \
    -DOPUS_INSTALL_PKG_CONFIG_MODULE=OFF \
    -DOPUS_INSTALL_CMAKE_CONFIG_MODULE=OFF
cmake --build build/opus_build_$3_$1 -j$(sysctl -n hw.ncpu)
cmake --install build/opus_build_$3_$1
rm -rf build/opus_build_$3_$1