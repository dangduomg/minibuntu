#!/bin/bash

set -euo pipefail

export DEBIAN_FRONTEND=noninteractive

apt-get update

apt-get install --no-install-recommends -y xorgxrdp xrdp

apt-get clean

rm -r /var/lib/apt/lists/*