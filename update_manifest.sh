#!/usr/bin/env bash
set -e

UPSTREAM_URL="https://gitlab.com/vanadium-oss/sm8550/motorola/rtwo/paranoid/manifest.git"
UPSTREAM_BRANCH="calcite"
TMP_DIR=$(mktemp -d)
trap 'rm -rf "$TMP_DIR"' EXIT

echo ">>> Descargando ultimo manifest de vanadium-oss ($UPSTREAM_BRANCH)..."
git clone --depth=1 -b "$UPSTREAM_BRANCH" "$UPSTREAM_URL" "$TMP_DIR"

REC_NAME="Project-PenguinOS/bootable_recovery"
if [ -d "$HOME/penguin/.repo/manifests" ]; then
  DETECTED=$(grep -rn 'path="bootable/recovery"' "$HOME/penguin/.repo/manifests/" | grep '<project' | sed -n 's/.*name="\([^"]*\)".*/\1/p' | head -n 1)
  [ -n "$DETECTED" ] && REC_NAME="$DETECTED"
fi

cp "$TMP_DIR/calcite.xml" ./calcite.xml
sed -i "s|AOSPA/android_bootable_recovery|$REC_NAME|g" ./calcite.xml

if git diff --quiet calcite.xml; then
  echo ">>> calcite.xml ya esta actualizado. No hay cambios nuevos."
  exit 0
fi

echo ">>> Cambios detectados en calcite.xml:"
git diff calcite.xml

git add calcite.xml
git commit -m "rtwo: sync calcite.xml from vanadium-oss ($(date +%Y-%m-%d))"
git push origin main
echo ">>> Manifest actualizado y subido a GitHub."
