#!/usr/bin/env bash
set -e

BRANCH=$(git ls-remote --symref https://github.com/Project-PenguinOS/manifest.git HEAD | awk '/^ref:/ {sub("refs/heads/", "", $2); print $2}')
repo init -u https://github.com/Project-PenguinOS/manifest.git -b "$BRANCH" --git-lfs --depth=1

rm -rf .repo/local_manifests
git clone https://github.com/2490Isma/penguin_rtwo_manifest.git .repo/local_manifests

repo sync -c -j24 --force-sync --no-clone-bundle --no-tags --optimized-fetch --prune

# Parche c2_store_abi_check para PenguinOS
sed -i 's/== 288/<= 288/g' \
  device/motorola/rtwo/c2_store_abi_check/abi_check_1_0.cpp \
  device/motorola/rtwo/c2_store_abi_check/abi_check_1_2.cpp

# Firma de mantenedor en Settings
FILE=$(grep -rl 'name="penguin_maintainer"' packages/apps/Settings/res/ | head -n 1)
if [ -n "$FILE" ]; then
  sed -i 's|<string name="penguin_maintainer"\([^>]*\)>.*</string>|<string name="penguin_maintainer"\1>Ism@.R \\"God bless you\\"</string>|g' "$FILE"
fi

./rom-build.sh rtwo
