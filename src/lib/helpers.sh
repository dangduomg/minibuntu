mount_build_overlay() {
    local lower_dir=$1
    local upper_dir=$2

    id=$(python3 "$lib_dir/gen-id.py")

    mkdir -p "$upper_dir" "$temp_dir/work-$id" "$temp_dir/merged-$id"

    mount -t overlay overlay \
        -o lowerdir="$lower_dir",upperdir="$upper_dir",workdir="$temp_dir/work-$id" \
        "$temp_dir/merged-$id"

    echo "$temp_dir/merged-$id"
}

spawn_container_exec() {
    local target=$1
    local path=$2

    systemd-nspawn -D "$target" \
        --machine="build-$(python3 "$lib_dir/gen-id.py")" \
        --as-pid2 "$path"
}