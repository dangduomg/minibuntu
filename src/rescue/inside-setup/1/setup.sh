phase_root=$(dirname "$(realpath "$0")")

apt-get clean

rm -r /var/lib/apt/lists/*
rm /etc/apt/apt.conf.d/01proxy