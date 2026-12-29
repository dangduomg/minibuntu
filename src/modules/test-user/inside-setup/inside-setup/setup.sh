#!/bin/bash

set -euo pipefail

setup_root=$(dirname $(realpath "$0"))

chown root -R "$setup_root/files"
cp -ar "$setup_root/files"/* /

systemctl enable add-test-user.service