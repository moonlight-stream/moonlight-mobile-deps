set -e

./opus-apple.sh arm64 iphoneos ios
./opus-apple.sh arm64 iphonesimulator ios-simulator
./opus-apple.sh x86_64 iphonesimulator ios-simulator
./opus-apple.sh arm64 appletvos tvos
./opus-apple.sh arm64 appletvsimulator tvos-simulator
./opus-apple.sh x86_64 appletvsimulator tvos-simulator
./libexpat-apple.sh arm64 iphoneos ios
./libexpat-apple.sh arm64 iphonesimulator ios-simulator
./libexpat-apple.sh x86_64 iphonesimulator ios-simulator
./libexpat-apple.sh arm64 appletvos tvos
./libexpat-apple.sh arm64 appletvsimulator tvos-simulator
./libexpat-apple.sh x86_64 appletvsimulator tvos-simulator
./openssl-apple.sh arm64 iphoneos ios
./openssl-apple.sh arm64 iphonesimulator ios-simulator
./openssl-apple.sh x86_64 iphonesimulator ios-simulator
./openssl-apple.sh arm64 appletvos tvos
./openssl-apple.sh arm64 appletvsimulator tvos-simulator
./openssl-apple.sh x86_64 appletvsimulator tvos-simulator
./FFmpeg.sh arm64 iphoneos ios
./FFmpeg.sh arm64 iphonesimulator ios-simulator
./FFmpeg.sh x86_64 iphonesimulator ios-simulator
./FFmpeg.sh arm64 appletvos tvos
./FFmpeg.sh arm64 appletvsimulator tvos-simulator
./FFmpeg.sh x86_64 appletvsimulator tvos-simulator
./SDL-apple.sh