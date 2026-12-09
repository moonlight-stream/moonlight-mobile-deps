#!/bin/bash
set -e

# $1 - Architecture
# $2 - SDK name (iphoneos/appletvos)
# $3 - OS name (ios/tvos)

export SDKROOT=$(xcrun --sdk $2 --show-sdk-path)
export LIBRARY_PATH="$LIBRARY_PATH:$SDKROOT/usr/lib"

# Build libexpat
cmake -S libexpat/expat -B build/libexpat_build_$3_$1 \
    -DCMAKE_SYSTEM_NAME=Darwin \
    -DCMAKE_OSX_ARCHITECTURES=$1 \
    -DCMAKE_OSX_SYSROOT="$SDKROOT" \
    -DCMAKE_OSX_DEPLOYMENT_TARGET="" \
    -DCMAKE_C_FLAGS="-m$3-version-min=$OS_MIN --target=$1-apple-$3" \
    -DCMAKE_EXE_LINKER_FLAGS="-m$3-version-min=$OS_MIN --target=$1-apple-$3" \
    -DCMAKE_BUILD_TYPE=Release \
    -DCMAKE_INSTALL_PREFIX="$PWD/build/libexpat_$3_$1" \
    -DCMAKE_INSTALL_LIBDIR=lib \
    -DCMAKE_POSITION_INDEPENDENT_CODE=ON \
    -DEXPAT_SHARED_LIBS=OFF \
    -DEXPAT_BUILD_TOOLS=OFF \
    -DEXPAT_BUILD_EXAMPLES=OFF \
    -DEXPAT_BUILD_TESTS=OFF \
    -DEXPAT_BUILD_DOCS=OFF \
    -DEXPAT_BUILD_PKGCONFIG=OFF
cmake --build build/libexpat_build_$3_$1 -j$(sysctl -n hw.ncpu)
cmake --install build/libexpat_build_$3_$1
rm -rf build/libexpat_build_$3_$1
