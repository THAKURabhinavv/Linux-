#!/bin/bash
# Author: THAKURabhinavv (24BCE11429)
# ------------------------------------------------------------
# 03-auditor.sh
# Audits a set of directories, including generic system paths
# and Git‑specific locations. For each existing directory it
# prints size, permissions and owner in aligned columns.
# ------------------------------------------------------------

# Base directories to audit
dirs=(
    "/etc"
    "/var/log"
)

# Append Git‑specific paths dynamically
git_paths=(
    "/usr/lib/git-core"
    "/etc/gitconfig"
)

# Combine arrays
dirs+=( "${git_paths[@]}" )

# Print table header
printf "%‑30s %‑10s %‑12s %‑s\n" "Path" "Size" "Permissions" "Owner"
printf "%‑30s %‑10s %‑12s %‑s\n" "----" "----" "-----------" "-----"

# Loop through each directory
for path in "${dirs[@]}"; do
    if [[ -e "$path" ]]; then
        # Use stat to retrieve size (in bytes), permissions and owner
        # %s = size in bytes, %A = access rights, %U = user name
        stat_output=$(stat -c "%s %A %U" "$path")
        size_bytes=$(echo "$stat_output" | awk '{print $1}')
        # Convert bytes to human readable using numfmt
        size_hr=$(numfmt --to=iec-i --suffix=B "$size_bytes")
        perms=$(echo "$stat_output" | awk '{print $2}')
        owner=$(echo "$stat_output" | awk '{print $3}')
        printf "%‑30s %‑10s %‑12s %‑s\n" "$path" "$size_hr" "$perms" "$owner"
    else
        printf "%‑30s %‑10s %‑12s %‑s\n" "$path" "N/A" "N/A" "N/A"
    fi
done
