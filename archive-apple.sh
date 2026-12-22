set -e

mkdir output

cp -R SDL/Xcode/SDL/build/SDL3.xcframework output/

mkdir output/FFmpeg
mkdir output/FFmpeg/lib
mkdir output/FFmpeg/lib/iOS
mkdir output/FFmpeg/lib/iOS-Sim
mkdir output/FFmpeg/lib/tvOS
mkdir output/FFmpeg/lib/tvOS-Sim

cp -R build/FFmpeg_ios_arm64/include output/FFmpeg/include

# Grab the private libavcodec headers we also require for the CBS interface
# These are not ABI stable, but that's fine since we statically link
cp FFmpeg/libavcodec/cbs.h output/FFmpeg/include/libavcodec/
cp FFmpeg/libavcodec/cbs_av1.h output/FFmpeg/include/libavcodec/
cp FFmpeg/libavcodec/av1.h output/FFmpeg/include/libavcodec/

lipo build/FFmpeg_ios_*/lib/libavcodec.a -create -o output/FFmpeg/lib/iOS/libavcodec.a
lipo build/FFmpeg_ios_*/lib/libavformat.a -create -o output/FFmpeg/lib/iOS/libavformat.a
lipo build/FFmpeg_ios_*/lib/libavutil.a -create -o output/FFmpeg/lib/iOS/libavutil.a

lipo build/FFmpeg_ios-simulator_*/lib/libavcodec.a -create -o output/FFmpeg/lib/iOS-Sim/libavcodec.a
lipo build/FFmpeg_ios-simulator_*/lib/libavformat.a -create -o output/FFmpeg/lib/iOS-Sim/libavformat.a
lipo build/FFmpeg_ios-simulator_*/lib/libavutil.a -create -o output/FFmpeg/lib/iOS-Sim/libavutil.a

lipo build/FFmpeg_tvos_*/lib/libavcodec.a -create -o output/FFmpeg/lib/tvOS/libavcodec.a
lipo build/FFmpeg_tvos_*/lib/libavformat.a -create -o output/FFmpeg/lib/tvOS/libavformat.a
lipo build/FFmpeg_tvos_*/lib/libavutil.a -create -o output/FFmpeg/lib/tvOS/libavutil.a

lipo build/FFmpeg_tvos-simulator_*/lib/libavcodec.a -create -o output/FFmpeg/lib/tvOS-Sim/libavcodec.a
lipo build/FFmpeg_tvos-simulator_*/lib/libavformat.a -create -o output/FFmpeg/lib/tvOS-Sim/libavformat.a
lipo build/FFmpeg_tvos-simulator_*/lib/libavutil.a -create -o output/FFmpeg/lib/tvOS-Sim/libavutil.a

lipo -info output/FFmpeg/lib/iOS/*.a
lipo -info output/FFmpeg/lib/iOS-Sim/*.a
lipo -info output/FFmpeg/lib/tvOS/*.a
lipo -info output/FFmpeg/lib/tvOS-Sim/*.a

mkdir output/opus
mkdir output/opus/lib
mkdir output/opus/lib/iOS
mkdir output/opus/lib/iOS-Sim
mkdir output/opus/lib/tvOS
mkdir output/opus/lib/tvOS-Sim

cp -R build/opus_ios_arm64/include output/opus/include

lipo build/opus_ios_*/lib/libopus.a -create -o output/opus/lib/iOS/libopus.a
lipo build/opus_ios-simulator_*/lib/libopus.a -create -o output/opus/lib/iOS-Sim/libopus.a

lipo build/opus_tvos_*/lib/libopus.a -create -o output/opus/lib/tvOS/libopus.a
lipo build/opus_tvos-simulator_*/lib/libopus.a -create -o output/opus/lib/tvOS-Sim/libopus.a

lipo -info output/opus/lib/iOS/*.a
lipo -info output/opus/lib/iOS-Sim/*.a
lipo -info output/opus/lib/tvOS/*.a
lipo -info output/opus/lib/tvOS-Sim/*.a

mkdir output/libexpat
mkdir output/libexpat/lib
mkdir output/libexpat/lib/iOS
mkdir output/libexpat/lib/iOS-Sim
mkdir output/libexpat/lib/tvOS
mkdir output/libexpat/lib/tvOS-Sim

cp -R build/libexpat_ios_arm64/include output/libexpat/include

lipo build/libexpat_ios_*/lib/libexpat.a -create -o output/libexpat/lib/iOS/libexpat.a
lipo build/libexpat_ios-simulator_*/lib/libexpat.a -create -o output/libexpat/lib/iOS-Sim/libexpat.a

lipo build/libexpat_tvos_*/lib/libexpat.a -create -o output/libexpat/lib/tvOS/libexpat.a
lipo build/libexpat_tvos-simulator_*/lib/libexpat.a -create -o output/libexpat/lib/tvOS-Sim/libexpat.a

lipo -info output/libexpat/lib/iOS/*.a
lipo -info output/libexpat/lib/iOS-Sim/*.a
lipo -info output/libexpat/lib/tvOS/*.a
lipo -info output/libexpat/lib/tvOS-Sim/*.a

mkdir output/openssl
mkdir output/openssl/lib
mkdir output/openssl/lib/iOS
mkdir output/openssl/lib/iOS-Sim
mkdir output/openssl/lib/tvOS
mkdir output/openssl/lib/tvOS-Sim

cp -R build/openssl_ios_arm64/include output/openssl/include

lipo build/openssl_ios_*/lib/libcrypto.a -create -o output/openssl/lib/iOS/libcrypto.a
lipo build/openssl_ios_*/lib/libssl.a -create -o output/openssl/lib/iOS/libssl.a
lipo build/openssl_ios-simulator_*/lib/libcrypto.a -create -o output/openssl/lib/iOS-Sim/libcrypto.a
lipo build/openssl_ios-simulator_*/lib/libssl.a -create -o output/openssl/lib/iOS-Sim/libssl.a

lipo build/openssl_tvos_*/lib/libcrypto.a -create -o output/openssl/lib/tvOS/libcrypto.a
lipo build/openssl_tvos_*/lib/libssl.a -create -o output/openssl/lib/tvOS/libssl.a
lipo build/openssl_tvos-simulator_*/lib/libcrypto.a -create -o output/openssl/lib/tvOS-Sim/libcrypto.a
lipo build/openssl_tvos-simulator_*/lib/libssl.a -create -o output/openssl/lib/tvOS-Sim/libssl.a

lipo -info output/openssl/lib/iOS/*.a
lipo -info output/openssl/lib/iOS-Sim/*.a
lipo -info output/openssl/lib/tvOS/*.a
lipo -info output/openssl/lib/tvOS-Sim/*.a

pushd output
zip -r -y ../moonlight-apple-deps.zip *
popd