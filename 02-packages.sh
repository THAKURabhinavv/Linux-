#!/bin/bash
# Author: THAKURabhinavv (24BCE11429)
# ------------------------------------------------------------
# 02-packages.sh
# Detects the package manager, checks if Git is installed,
# prints its version, and displays philosophy notes for four
# popular FOSS tools.
# ------------------------------------------------------------

# Function to detect package manager
detect_pkg_manager() {
    if command -v apt-get >/dev/null 2>&1; then
        echo "apt"
    elif command -v dnf >/dev/null 2>&1; then
        echo "dnf"
    elif command -v yum >/dev/null 2>&1; then
        echo "yum"
    elif command -v pacman >/dev/null 2>&1; then
        echo "pacman"
    else
        echo "unknown"
    fi
}

pkg_manager=$(detect_pkg_manager)

# Define the package name for Git based on the manager (most use 'git')
git_pkg="git"

# Check installation status
if command -v git >/dev/null 2>&1; then
    status="INSTALLED"
    # Extract version (e.g., git version 2.34.1)
    version=$(git --version)
else
    status="NOT INSTALLED"
    version="N/A"
fi

# Header
echo "================================================================================"
echo "                   Git AUDIT - PACKAGE INSPECTOR                 "
echo "================================================================================"
printf "Package Manager: %s\n" "$pkg_manager"
printf "Status: %s is %s on this %s system.\n" "$git_pkg" "$status" "$( [[ $pkg_manager == apt ]] && echo "Debian/Ubuntu" || echo "$pkg_manager")"
printf "Version: %s\n" "$version"
echo "--------------------------------------------------------------------------------"
echo "FOSS Philosophy Notes:"

# Case statement for four tools
case "$git_pkg" in
    git)
        echo " - Git: A distributed version control system that embodies the freedom to collaborate and share code."
        ;;
esac

# Additional tools
tool="vim"
case "$tool" in
    vim)
        echo " - Vim: A powerful text editor that respects user freedom through open source licensing."
        ;;
esac

tool="gcc"
case "$tool" in
    gcc)
        echo " - GCC: The GNU Compiler Collection, a cornerstone of free software development."
        ;;
esac

tool="python3"
case "$tool" in
    python3)
        echo " - Python: An interpreted language whose community-driven development fuels open innovation."
        ;;
esac

echo "================================================================================"
