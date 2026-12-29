set -euo pipefail

source "$lib_dir/helpers.sh"

my_src_dir=$(dirname $(realpath "$0"))
my_build_dir=$mod_build_dir/$(basename $my_src_dir)
inside_setup_dir=$my_src_dir/inside-setup

if [[ -d "$my_build_dir" ]]; then
    rm -r "$my_build_dir"
fi
mkdir -p "$my_build_dir"

http_proxy=http://127.0.0.1:3142 debootstrap \
    --arch=amd64 \
    --variant=minbase \
    noble \
    "$my_build_dir"

target=$(mount_build_overlay "$inside_setup_dir" "$my_build_dir")

spawn_container_exec "$target" /inside-setup/setup.sh

umount "$target"
rm -r "$my_build_dir/inside-setup"