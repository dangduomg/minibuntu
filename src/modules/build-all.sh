set -euo pipefail

bash "$mod_dir/base/build.sh"
bash "$mod_dir/canon/build.sh"
bash "$mod_dir/live/build.sh"
bash "$mod_dir/canon-calamares-settings/build.sh"
bash "$mod_dir/remove-proxy/build.sh"
bash "$mod_dir/test-user/build.sh"
bash "$mod_dir/xrdp/build.sh"