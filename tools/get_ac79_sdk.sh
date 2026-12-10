#!/bin/sh
# SPDX-License-Identifier: GPL-3.0-only
# Provision the AC79 SDK revision used to package the firmware.
#   sh tools/get_ac79_sdk.sh [DEST]    (default: ~/fw-AC79_AIoT_SDK)
set -e

tag=AC79NN_SDK_V1.2.1_2023-12-13
revision=d179b4484759423312073f5fbb232501aa491047
dest=${1:-"$HOME/fw-AC79_AIoT_SDK"}
parent=$(dirname "$dest")
name=$(basename "$dest")
dest="$parent/$name"
scratch="$parent/.$name.hifm-provisioning"
mkdir -p "$parent"
if ! mkdir "$scratch"; then
    echo "get_ac79_sdk.sh: cannot reserve $scratch. Use another destination or retry after provisioning finishes." >&2
    exit 1
fi
trap 'rm -rf -- "$scratch"' EXIT

if [ -e "$dest" ] || [ -L "$dest" ]; then
    if [ "$(git -C "$dest" rev-parse HEAD 2>/dev/null)" = "$revision" ]; then
        echo "AC79_SDK=$dest ($revision)"
        exit 0
    fi
    echo "get_ac79_sdk.sh: $dest already exists. Choose a new destination for SDK revision $revision." >&2
    exit 1
fi

# The upstream Git host occasionally drops a transfer.
for attempt in 1 2 3; do
    if git clone --quiet --depth 1 --branch "$tag" \
        https://gitee.com/Jieli-Tech/fw-AC79_AIoT_SDK.git "$scratch/sdk"; then
        break
    fi
    if [ "$attempt" = 3 ]; then
        exit 1
    fi
    rm -rf -- "$scratch/sdk"
    sleep 2
done

actual=$(git -C "$scratch/sdk" rev-parse HEAD)
if [ "$actual" != "$revision" ]; then
    echo "get_ac79_sdk.sh: $tag resolved to $actual (expected $revision)." >&2
    exit 1
fi
if [ -e "$dest" ] || [ -L "$dest" ]; then
    echo "get_ac79_sdk.sh: $dest appeared during provisioning. Choose a new destination." >&2
    exit 1
fi
mv "$scratch/sdk" "$dest"
echo "AC79_SDK=$dest ($revision)"
