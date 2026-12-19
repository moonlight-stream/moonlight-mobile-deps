#!/bin/bash
set -e

OS_MIN="${OS_MIN:-17.0}"
PROJECT="SDL/Xcode/SDL/SDL.xcodeproj"
SCHEME="SDL3"
OUTPUT_DIR="SDL/Xcode/SDL/build"

ARCHIVE_DIR="$(mktemp -d)"
trap 'rm -rf "${ARCHIVE_DIR}"' EXIT

# iOS device
xcodebuild archive \
    -project "${PROJECT}" \
    -scheme "${SCHEME}" \
    -configuration Release \
    -archivePath "${ARCHIVE_DIR}/SDL3-iphoneos.xcarchive" \
    -destination 'generic/platform=iOS' \
    IPHONEOS_DEPLOYMENT_TARGET="${OS_MIN}" \
    BUILD_LIBRARY_FOR_DISTRIBUTION=YES \
    SKIP_INSTALL=NO

# iOS simulator
xcodebuild archive \
    ONLY_ACTIVE_ARCH=NO \
    -project "${PROJECT}" \
    -scheme "${SCHEME}" \
    -configuration Release \
    -archivePath "${ARCHIVE_DIR}/SDL3-iphonesimulator.xcarchive" \
    -destination 'generic/platform=iOS Simulator' \
    IPHONEOS_DEPLOYMENT_TARGET="${OS_MIN}" \
    BUILD_LIBRARY_FOR_DISTRIBUTION=YES \
    SKIP_INSTALL=NO

# tvOS device
xcodebuild archive \
    -project "${PROJECT}" \
    -scheme "${SCHEME}" \
    -configuration Release \
    -archivePath "${ARCHIVE_DIR}/SDL3-appletvos.xcarchive" \
    -destination 'generic/platform=tvOS' \
    TVOS_DEPLOYMENT_TARGET="${OS_MIN}" \
    BUILD_LIBRARY_FOR_DISTRIBUTION=YES \
    SKIP_INSTALL=NO

# tvOS simulator
xcodebuild archive \
    ONLY_ACTIVE_ARCH=NO \
    -project "${PROJECT}" \
    -scheme "${SCHEME}" \
    -configuration Release \
    -archivePath "${ARCHIVE_DIR}/SDL3-appletvsimulator.xcarchive" \
    -destination 'generic/platform=tvOS Simulator' \
    TVOS_DEPLOYMENT_TARGET="${OS_MIN}" \
    BUILD_LIBRARY_FOR_DISTRIBUTION=YES \
    SKIP_INSTALL=NO

# Create final xcframework
mkdir -p "${OUTPUT_DIR}"
echo "*" > "${OUTPUT_DIR}/.gitignore"
rm -rf "${OUTPUT_DIR}/SDL3.xcframework"

xcodebuild -create-xcframework \
    -framework "${ARCHIVE_DIR}/SDL3-iphoneos.xcarchive/Products/Library/Frameworks/SDL3.framework" \
    -debug-symbols "${ARCHIVE_DIR}/SDL3-iphoneos.xcarchive/dSYMs/SDL3.framework.dSYM" \
    -framework "${ARCHIVE_DIR}/SDL3-iphonesimulator.xcarchive/Products/Library/Frameworks/SDL3.framework" \
    -framework "${ARCHIVE_DIR}/SDL3-appletvos.xcarchive/Products/Library/Frameworks/SDL3.framework" \
    -debug-symbols "${ARCHIVE_DIR}/SDL3-appletvos.xcarchive/dSYMs/SDL3.framework.dSYM" \
    -framework "${ARCHIVE_DIR}/SDL3-appletvsimulator.xcarchive/Products/Library/Frameworks/SDL3.framework" \
    -output "${OUTPUT_DIR}/SDL3.xcframework"
