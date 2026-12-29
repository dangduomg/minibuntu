#!/bin/bash

source "$(dirname $(realpath "$0"))/prologue.sh"

export merge_dir=$src_dir/merges
export merge_build_dir=$build_dir/merges
export mod_build_dir=$build_dir/modules

if echo "$*" | grep -q all; then
    for merge in "$merge_dir"/*; do
        bash "$merge"
    done
else
    for merge in "$@"; do
        bash "$merge_dir/$merge.sh"
    done
fi