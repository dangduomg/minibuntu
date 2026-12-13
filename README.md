# minibuntu

A set of Ubuntu spins with a mission for smallness.

Right now contains five spins:

- base (internal)
- rescue
- carl (private, tailored to @carldev14)
- canon (this is the canonical distro; can be referred simply as "minibuntu")
- ice

# What is special about minibuntu

Compare minibuntu-rescue with SystemRescue:

- minibuntu-rescue-2025.09.19.00.15.26.iso: 666 MiB
- systemrescue-12.02-amd64.iso: 1125 MiB

As can be seen, minibuntu-rescue is only about half the size of
SystemRescue, while still having enough features to be usable.

Even with minibuntu-canon, which is more than twice as heavy, compare with
Xubuntu's official ISO:

- minibuntu-canon-2025.12.18.00.07.39.iso: 1.5 GB
- xubuntu-24.04.3-desktop-amd64.iso: ~4.0 GB

minibuntu spins aim to reduce ISO size as much as possible while still
being feature-rich and broadly compatible with most PCs. This reduces
download time, great for people with low Internet bandwidth, with the
side effect of being less bloated than normal ISOs as well.

# Requirements

Building any minibuntu spin now requires Ubuntu 24.04 amd64 or newer,
along with these packages:

- debootstrap
- systemd-container
- wget
- unzip
- rsync
- squashfs-tools
- xorriso
- apt-cacher-ng

This is optional but is used for testing:

- qemu-system-x86

# How to build

1. Clone the project and `cd` to the project root
2. Create the base root first by running
   `sudo ./buildroot.sh base`
3. Then create your favorite spin's root by running
   `sudo ./buildroot.sh <spinname>`
4. Once the root is built, run `sudo ./buildiso.sh <spinname>` to build a ready
   to use ISO at `build/iso`
5. Or test the root with a lightweight container using
   `sudo ./run.sh <spinname>`

# Screenshots

minibuntu-canon on container:
![](./screenshots/canon-newer.png)

earlier minibuntu-canon on QEMU:
![](./screenshots/canon-new.png)

minibuntu-canon's installer:
![](./screenshots/installer.png)

minibuntu-canon on QEMU (even earlier version):
![](./screenshots/canon.png)

minibuntu-rescue on QEMU running htop (very light!):
![](./screenshots/htop.png)

minibuntu-rescue running on real hardware (Surface Laptop 4), with almost all
GUI apps and Wi-Fi showcased:
![](./screenshots/real%20hardware.png)

minibuntu-carl on QEMU:
![](./screenshots/carl.png)
