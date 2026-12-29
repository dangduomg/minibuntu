#!/bin/bash

set -euo pipefail

export DEBIAN_FRONTEND=noninteractive

setup_root=$(dirname $(realpath "$0"))

chown root -R "$setup_root/files"
cp -ar "$setup_root/files"/* /

apt-get update

# casper
apt-get install --no-install-recommends -y casper

# system tools (live only)
apt-get install --no-install-recommends -y \
    usb-creator-gtk \
    gnome-disk-utility \
    gparted \
    hardinfo

# autologin
apt-get install --no-install-recommends -y lightdm-autologin-greeter

# calamares installer and qt themes
apt-get install --no-install-recommends -y \
    rsync \
    busybox-syslogd \
    qt5ct qt5-style-kvantum orchis-kde \
    calamares

# boot-repair
apt-get install --no-install-recommends -y libnotify-dev boot-repair

apt-get clean

rm -r /var/lib/apt/lists/*