#!/bin/bash

source "$(dirname $(realpath "$0"))/prologue.sh"

merge=$1

id=$(python3 "$lib_dir/gen-id.py")

run_dir=$temp_dir/run-$id
mkdir -p "$run_dir"/{upper,work,merged}

mount -t overlay overlay \
    -o lowerdir="$build_dir/modules/test-user:$build_dir/modules/xrdp:$build_dir/merges/$merge" \
    -o upperdir="$run_dir/upper",workdir="$run_dir/work" \
    "$run_dir/merged"

systemd-run systemd-nspawn -b -D "$run_dir/merged" --machine="run-$id"

echo "The virtual container is now running with machine name run-$id"