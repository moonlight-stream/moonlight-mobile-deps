#!/bin/bash
set -e

# $1 - Architecture
# $2 - SDK name (iphoneos/iphonesimulator/appletvos/appletvsimulator)
# $3 - OS name (ios/ios-simulator/tvos/tvos-simulator)

OS_MIN="${OS_MIN:-17.0}"
SDKROOT="$(xcrun --sdk "$2" --show-sdk-path)"
CC_BIN="$(xcrun --sdk "$2" -f clang)"
BASE_ARGS="no-shared no-tests no-apps no-legacy no-dso"

# Use iossimulator-*-xcrun for all slices so bn_ops (and generated
# configuration.h) stays identical across arm64 and x86_64; CC and
# compiler flags select the exact Apple SDK, OS, and deployment target.
case "$1" in
    arm64)
        OPENSSL_TARGET="iossimulator-arm64-xcrun"
        ;;
    x86_64)
        OPENSSL_TARGET="iossimulator-x86_64-xcrun"
        ;;
    *)
        echo "Unsupported architecture: $1" >&2
        exit 1
        ;;
esac

BUILD_DIR="$PWD/build/openssl_build_$3_$1"
INSTALL_DIR="$PWD/build/openssl_$3_$1"

rm -rf "$BUILD_DIR" "$INSTALL_DIR"
mkdir -p "$BUILD_DIR"

pushd "$BUILD_DIR"
CC="$CC_BIN" "$OLDPWD/openssl/Configure" "$OPENSSL_TARGET" $BASE_ARGS \
    --prefix="$INSTALL_DIR" \
    --openssldir="$INSTALL_DIR/ssl" \
    --libdir=lib \
    -isysroot "$SDKROOT" \
    "-m$3-version-min=$OS_MIN" \
    "--target=$1-apple-$3"
make build_libs -j$(sysctl -n hw.ncpu)
make install_dev
popd

rm -rf "$BUILD_DIR"
