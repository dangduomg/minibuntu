#!/bin/bash

set -euo pipefail

export setup_root=$(dirname "$(realpath "$0")")

setup_phases=$(find "$setup_root" -mindepth 1 -maxdepth 1 -type d | sort -n)

for phase in $setup_phases; do
    echo "Running setup phase: $phase"
    chown root -R "$phase/files"
    cp -ar "$phase/files"/* /
    bash "$phase/setup.sh"
done