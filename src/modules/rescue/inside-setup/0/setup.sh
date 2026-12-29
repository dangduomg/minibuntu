phase_root=$(dirname "$(realpath "$0")")

export DEBIAN_FRONTEND=noninteractive

apt-get update

# core
apt-get install --no-install-recommends -y \
    software-properties-common \
    lightdm-autologin-greeter \
    libasound2t64 \
    libdbus-glib-1-2

# ui
apt-get install --no-install-recommends -y \
    xorg icewm xfce4-terminal xfce4-appfinder

# system tools
apt-get install --no-install-recommends -y \
    xfe \
    network-manager-gnome \
    policykit-1-gnome

# recovery tools
apt-get install --no-install-recommends -y \
    gparted \
    hardinfo \
    chntpw \
    clonezilla \
    nwipe \
    clamtk \
    testdisk \
    gnome-disk-utility \
    usb-creator-gtk \
    timeshift

# utilities
apt-get install --no-install-recommends -y \
    htop \
    xarchiver \
    ghex \
    xpdf \
    galculator \
    abiword

# games :)
apt-get install --no-install-recommends -y \
    xsol xdemineur

# boot-repair
add-apt-repository -y ppa:yannubuntu/boot-repair
apt-get update
apt-get install --no-install-recommends -y libnotify-dev boot-repair

# browser
apt-get install --no-install-recommends -y \
    "$phase_root/palemoon_33.9.1.sse2.gtk3_amd64.deb"