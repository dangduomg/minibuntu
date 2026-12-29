set -euo pipefail

phase_root=$(dirname "$(realpath "$0")")

export DEBIAN_FRONTEND=noninteractive

apt-get update

# core
apt-get install --no-install-recommends -y \
    linux-generic \
    locales \
    plymouth plymouth-themes \
    xdg-user-dirs \
    xdg-user-dirs-gtk \
    pulseaudio \
    python3-psutil \
    policykit-desktop-privileges

# remove old kernel version
apt-get autoremove --purge -y \
    linux-image-6.8.0-31-generic
apt-get autoremove --purge -y \
    linux-modules-extra-6.8.0-31-generic
update-initramfs -d -k 6.8.0-31-generic

# flatpak
# no packages are installed by default for lightness
apt-get install --no-install-recommends -y \
    flatpak \
    xdg-desktop-portal \
    xdg-desktop-portal-gtk

# ui
apt-get install --no-install-recommends -y \
    xfce4 xfce4-notifyd tumbler xfce4-whiskermenu-plugin \
    xfce4-pulseaudio-plugin xfce4-power-manager-plugins \
    lightdm-gtk-greeter light-locker

# theme
apt-get install --no-install-recommends -y \
    orchis-gtk-theme papirus-icon-theme bibata-cursor-theme fonts-ubuntu \
    fonts-noto-core fonts-noto-cjk fonts-noto-color-emoji

# system tools
apt-get install --no-install-recommends -y \
    xfce4-terminal \
    network-manager-gnome \
    policykit-1-gnome \
    xfce4-taskmanager \
    synaptic \
    gnome-software \
    gnome-software-plugin-flatpak \
    ubuntu-release-upgrader-gtk \
    language-selector-gnome \
    blueman \
    thunar-volman \
    timeshift
apt-get autoremove --purge -y xterm

# utilities
apt-get install --no-install-recommends -y \
    mate-calc \
    pluma \
    eom \
    parole \
    pavucontrol \
    xfce4-screenshooter \
    atril \
    engrampa \
    abiword \
    gnumeric \
    transmission-gtk \
    thunar-archive-plugin \
    menulibre \
    mugshot

# browser
apt-get install --no-install-recommends -y firefox

# mate-admin-tools-4all
dpkg-deb -b "$phase_root/mate-admin-tools-4all/" \
    /tmp/mate-admin-tools-4all.deb
apt-get install --no-install-recommends -y \
    /tmp/mate-admin-tools-4all.deb