#!/data/data/com.termux/files/usr/bin/bash
set -e
echo "Compilando Prime TV Prime BR no Termux..."
mkdir -p build/gen build/obj build/dex build/apk
aapt2 compile --dir app/src/main/res -o build/res.zip
aapt2 link -I $PREFIX/share/aapt2/android.jar --manifest app/src/main/AndroidManifest.xml -A app/src/main/assets -R build/res.zip --java build/gen -o build/unaligned.apk
javac -source 1.8 -target 1.8 -bootclasspath $PREFIX/share/aapt2/android.jar -d build/obj build/gen/com/primetv/primebr/R.java app/src/main/java/com/primetv/primebr/MainActivity.java
d8 --lib $PREFIX/share/aapt2/android.jar --output build/dex $(find build/obj -name "*.class")
cp build/unaligned.apk build/unsigned.apk
cd build/dex && zip -u ../unsigned.apk classes.dex && cd ../..
zipalign -f 4 build/unsigned.apk build/aligned.apk
apksigner sign --ks ~/.android/debug.keystore --ks-pass pass:android --out PrimeTVPrimeBR.apk build/aligned.apk
echo "Pronto! APK gerado: PrimeTVPrimeBR.apk"
