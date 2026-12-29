#!/bin/bash

set -euo pipefail

setup_root=$(dirname "$(realpath "$0")")

apt-get update

dpkg-deb -b "$setup_root/calamares-settings" \
    /tmp/canon-calamares-settings.deb
apt-get install --no-install-recommends -y \
    /tmp/canon-calamares-settings.deb

apt-get clean

rm -r /var/lib/apt/lists/*