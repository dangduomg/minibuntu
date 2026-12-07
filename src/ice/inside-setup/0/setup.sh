phase_root=$(dirname "$(realpath "$0")")

export DEBIAN_FRONTEND=noninteractive

apt-get update

# core
apt-get install --no-install-recommends -y \
    linux-generic \
    locales \
    plymouth plymouth-themes \
    lightdm \
    xdg-user-dirs \
    xdg-user-dirs-gtk \
    pulseaudio \
    python3-psutil \
    policykit-desktop-privileges \
    software-properties-common

# remove old kernel version
apt-get autoremove --purge -y \
    linux-image-6.8.0-31-generic
apt-get autoremove --purge -y \
    linux-modules-extra-6.8.0-31-generic
apt-get autoremove --purge -y

# ui
apt-get install --no-install-recommends -y \
    xorg lightdm-gtk-greeter light-locker \
    icewm lxappearance xfce4-terminal

# theme
apt-get install -y \
    materia-gtk-theme numix-icon-theme fonts-ubuntu

# system tools
apt-get install --no-install-recommends -y \
    pcmanfm \
    network-manager-gnome \
    policykit-1-gnome \
    xfce4-taskmanager \
    synaptic \
    ubuntu-release-upgrader-gtk \
    timeshift \
    lxrandr

# utilities
apt-get install --no-install-recommends -y \
    pluma \
    pavucontrol \
    xfce4-screenshooter \
    engrampa \
    menulibre

# browser
apt-get install --no-install-recommends -y firefox

# system tools (live only)
apt-get install --no-install-recommends -y \
    usb-creator-gtk \
    gnome-disk-utility \
    gparted \
    hardinfo

# autologin (live only)
apt-get install --no-install-recommends -y lightdm-autologin-greeter

# calamares installer and qt themes (live only)
apt-get install --no-install-recommends -y \
    rsync \
    busybox-syslogd \
    qt5ct qt5-style-kvantum orchis-kde \
    calamares

# boot-repair (live only)
apt-get install --no-install-recommends -y libnotify-dev boot-repair

# mate-admin-tools-4all
dpkg-deb -b --root-owner-group "$phase_root/mate-admin-tools-4all/" \
    "$phase_root/mate-admin-tools-4all.deb"
apt-get install --no-install-recommends -y \
    "$phase_root/mate-admin-tools-4all.deb"