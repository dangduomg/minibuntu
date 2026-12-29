set -euo pipefail

pushd "$mod_build_dir"

name=canon
dependencies=remove-proxy:canon-calamares-settings:live:canon:base

mkdir -p "$merge_build_dir/$name"

if findmnt "$merge_build_dir/$name"; then
    umount "$merge_build_dir/$name"
fi

mount -t overlay overlay -o lowerdir="$dependencies" \
    "$merge_build_dir/$name"

popd