set -euo pipefail

phase_root=$(dirname "$(realpath "$0")")

apt-get autoremove --purge -y

apt-get clean

rm -r /var/lib/apt/lists/*