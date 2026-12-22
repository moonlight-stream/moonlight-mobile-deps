set -e

mkdir output

mkdir output/opus
mkdir output/opus/include
mkdir output/opus/arm64-v8a
mkdir output/opus/armeabi-v7a
mkdir output/opus/x86
mkdir output/opus/x86_64

cp opus/android/arm64-v8a/include/opus/* output/opus/include
cp opus/android/arm64-v8a/lib/libopus.a output/opus/arm64-v8a
cp opus/android/armeabi-v7a/lib/libopus.a output/opus/armeabi-v7a
cp opus/android/x86/lib/libopus.a output/opus/x86
cp opus/android/x86_64/lib/libopus.a output/opus/x86_64

mkdir output/openssl
mkdir output/openssl/arm64-v8a
mkdir output/openssl/armeabi-v7a
mkdir output/openssl/x86
mkdir output/openssl/x86_64

cp -R openssl/android/include output/openssl/
cp openssl/android/arm64-v8a/libcrypto.a openssl/android/arm64-v8a/libssl.a output/openssl/arm64-v8a
cp openssl/android/armeabi-v7a/libcrypto.a openssl/android/armeabi-v7a/libssl.a output/openssl/armeabi-v7a
cp openssl/android/x86/libcrypto.a openssl/android/x86/libssl.a output/openssl/x86
cp openssl/android/x86_64/libcrypto.a openssl/android/x86_64/libssl.a output/openssl/x86_64

mkdir output/libexpat
mkdir output/libexpat/include
mkdir output/libexpat/arm64-v8a
mkdir output/libexpat/armeabi-v7a
mkdir output/libexpat/x86
mkdir output/libexpat/x86_64

cp libexpat/android/arm64-v8a/include/* output/libexpat/include
cp libexpat/android/arm64-v8a/lib/libexpat.a output/libexpat/arm64-v8a
cp libexpat/android/armeabi-v7a/lib/libexpat.a output/libexpat/armeabi-v7a
cp libexpat/android/x86/lib/libexpat.a output/libexpat/x86
cp libexpat/android/x86_64/lib/libexpat.a output/libexpat/x86_64

pushd output
zip -r -y ../moonlight-android-deps.zip *
popd