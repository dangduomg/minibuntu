set -euo pipefail

export DEBIAN_FRONTEND=noninteractive

apt-get upgrade -y

apt-get clean

rm -r /var/lib/apt/lists/*