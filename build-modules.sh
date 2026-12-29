#!/bin/bash

source "$(dirname $(realpath "$0"))/prologue.sh"

export mod_dir=$src_dir/modules
export mod_nb_dir=$src_dir/modules-nobuild
export mod_build_dir=$project_root/build/modules

if echo "$*" | grep -q all; then
    bash "$mod_dir/build-all.sh"
else
    for mod in "$@"; do
        bash "$mod_dir/$mod/build.sh"
    done
fi