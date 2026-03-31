#!/bin/bash
# Author: THAKURabhinavv (24BCE11429)
# ------------------------------------------------------------
# 01-identify.sh
# This script gathers basic system information such as
# Linux distribution, kernel version, current user, home
# directory, system uptime and the current date/time.
# It ends with a static Open Source freedom message.
# ------------------------------------------------------------

# Extract Linux distribution information from /etc/os-release
if [[ -f /etc/os-release ]]; then
    # Source the file to get variables like PRETTY_NAME
    . /etc/os-release
    distro="${PRETTY_NAME}"
else
    distro="Unknown Distribution"
fi

# Kernel version using uname
kernel=$(uname -r)

# Current logged‑in user
current_user=$(whoami)

# Home directory of the current user
home_dir=$HOME

# System uptime (pretty format)
uptime_info=$(uptime -p 2>/dev/null || uptime | awk -F'up ' '{print $2}' | cut -d',' -f1)

# Current date and time in the required format
current_date=$(date +"%a %b %d %Y %H:%M:%S %Z%z (Coordinated Universal Time)")

# Display the collected information
echo "================================================================================"
echo "                   Git AUDIT - SYSTEM IDENTITY                    "
echo "================================================================================"
printf "Linux Distribution: %s\n" "$distro"
printf "Kernel Version:     %s\n" "$kernel"
printf "Current User:       %s\n" "$current_user"
printf "Home Directory:     %s\n" "$home_dir"
printf "System Uptime:      %s\n" "$uptime_info"
printf "Current Date/Time:  %s\n" "$current_date"
echo "--------------------------------------------------------------------------------"
echo "Message: This system runs on Open Source software, providing freedom to study, change, and distribute."
echo "================================================================================"
