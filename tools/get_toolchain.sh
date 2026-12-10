#!/bin/sh
# SPDX-License-Identifier: GPL-3.0-only
# Copyright (C) 2026 Leo Kuroshita (@kurogedelic), Hügelton Instruments
# Install the pinned JieLi Linux toolchain and link it as DEST/toolchain.
#   sh tools/get_toolchain.sh [DEST [ARCHIVE]]    (default: ~/.jieli)
set -e

release=jieli-linux-toolchains-20260730.1
expected=a1545cddbc451a06bac43eb5cd96d831470c42a97c5c0b1f98879a20fc7647bd
dest=${1:-"$HOME/.jieli"}
archive=${2:-}

if [ -z "$archive" ]; then
    scratch=$(mktemp -d)
    trap 'rm -rf -- "$scratch"' EXIT
    archive="$scratch/$release.tar.xz"
    curl -fsSL --retry 3 -o "$archive" \
        "https://jl-update.oss-cn-shenzhen.aliyuncs.com/$release.tar.xz"
fi

if command -v sha256sum >/dev/null 2>&1; then
    checksum=$(sha256sum < "$archive")
else
    checksum=$(shasum -a 256 < "$archive")
fi
if [ "${checksum%% *}" != "$expected" ]; then
    echo "get_toolchain.sh: SHA-256 mismatch for $archive (expected $expected). Supply $release.tar.xz." >&2
    exit 1
fi

if [ -d "$dest/toolchain" ] && [ ! -L "$dest/toolchain" ]; then
    echo "get_toolchain.sh: $dest/toolchain is a directory. Choose another installation destination." >&2
    exit 1
fi
mkdir -p "$dest"
tar -xJf "$archive" -C "$dest"
ln -sfn "$release" "$dest/toolchain"
echo "JIELI_TOOLCHAIN=$dest/toolchain ($release)"
