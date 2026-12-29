set -euo pipefail

if [[ "$EUID" -ne 0 ]]; then
    echo 'This script should be run as root.'
    exit 1
fi

export project_root=$(dirname "$(realpath "${BASH_SOURCE[0]}")")
export src_dir=$project_root/src
export lib_dir=$src_dir/lib
export build_dir=$project_root/build
export temp_dir=$build_dir/temp