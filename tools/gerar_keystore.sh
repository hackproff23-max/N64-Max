#!/usr/bin/env bash
# Gera SUA chave de assinatura. Guarde o arquivo e a senha: sem eles voce
# nao consegue atualizar o app instalado (a assinatura precisa ser a mesma).
# Termux: pkg install openjdk-17
read -rsp "Senha da keystore: " PASS; echo
keytool -genkeypair -keystore n64oid-release.keystore -storetype PKCS12 \
  -alias n64oid -keyalg RSA -keysize 2048 -validity 10000 \
  -storepass "$PASS" -keypass "$PASS" -dname "CN=N64oid HD, O=hackproff23-max, C=BR"
echo "Pronto. Para o GitHub Actions:  base64 -w0 n64oid-release.keystore"
