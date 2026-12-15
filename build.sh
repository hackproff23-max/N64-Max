#!/usr/bin/env bash
# Build local (PC Linux/Mac com Java 17+). No Termux use o GitHub Actions.
# Uso: KS=meu.keystore ALIAS=n64oid PASS=senha ./build.sh
set -e
[ -f apktool.jar ] || curl -sL -o apktool.jar https://github.com/iBotPeaches/Apktool/releases/download/v3.0.3/apktool_3.0.3.jar
[ -f uber.jar ]    || curl -sL -o uber.jar https://github.com/patrickfav/uber-apk-signer/releases/download/v1.3.0/uber-apk-signer-1.3.0.jar
java -jar apktool.jar b . -o N64oid_unsigned.apk
java -jar uber.jar --apks N64oid_unsigned.apk --ks "${KS:?defina KS}" --ksAlias "${ALIAS:?defina ALIAS}" \
  --ksPass "${PASS:?defina PASS}" --ksKeyPass "${PASS}" --out dist --allowResign
echo "APK assinado em dist/"
