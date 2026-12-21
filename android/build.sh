#!/usr/bin/env bash
# Builds out/BermudaWeather.apk with the Android SDK's own tools. Needs ANDROID_HOME, KEYSTORE and KS_PASS.
set -euo pipefail
cd "$(dirname "$0")/.."
python3 build.py
VER=$(cat VERSION); IFS=. read -r A B C <<<"$VER"; CODE=$((A * 10000 + B * 100 + C))
SDK=${ANDROID_HOME:-$ANDROID_SDK_ROOT}
# Newest stable versions only, never previews or betas.
BT=$(ls -d "$SDK"/build-tools/* | grep -E '/[0-9.]+$' | sort -V | tail -1)
JAR=$(ls -d "$SDK"/platforms/android-* | grep -E '/android-[0-9]+$' | sort -V | tail -1)/android.jar
echo "Build tools $BT, platform $JAR, version $VER ($CODE)"
O=out; rm -rf $O; mkdir -p $O/assets $O/classes $O/gen
cp dist/app.html $O/assets/app.html
cp icon/icon-256.png $O/assets/icon.png
"$BT/aapt2" compile --dir android/res -o $O/res.zip
"$BT/aapt2" link -o $O/unsigned.apk -I "$JAR" --manifest android/AndroidManifest.xml -A $O/assets \
  --min-sdk-version 24 --target-sdk-version 34 --version-code $CODE --version-name "$VER" --java $O/gen $O/res.zip
javac -nowarn -Xlint:-options -source 8 -target 8 -bootclasspath "$JAR" -classpath "$JAR" -d $O/classes $(find android/src $O/gen -name '*.java')
"$BT/d8" --release --min-api 24 --lib "$JAR" --output $O $(find $O/classes -name '*.class')
(cd $O && zip -q unsigned.apk classes.dex)
"$BT/zipalign" -f -p 4 $O/unsigned.apk $O/aligned.apk
"$BT/apksigner" sign --ks "$KEYSTORE" --ks-pass env:KS_PASS --ks-key-alias app --out $O/BermudaWeather.apk $O/aligned.apk
"$BT/apksigner" verify $O/BermudaWeather.apk
ls -l $O/BermudaWeather.apk
