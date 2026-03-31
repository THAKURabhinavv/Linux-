#!/bin/bash
# Author: THAKURabhinavv (24BCE11429)
# ------------------------------------------------------------
# 04-logs.sh
# Analyzes a given log file for a specific keyword.
# Counts total occurrences and displays the last five matching lines.
# ------------------------------------------------------------

# Verify that a log file argument was supplied
if [[ -z "$1" ]]; then
    echo "Usage: $0 <log_file_path> <keyword>"
    exit 1
fi

log_file="$1"
keyword="${2:-}"

# Suggest a realistic Git log path (comment for documentation)
# Typical Git daemon logs can be found at /var/log/git.log
# ------------------------------------------------------------

# Initialize counter and an array to hold matching lines
count=0
matches=()

# Read the log file line by line
while IFS= read -r line; do
    # If a keyword was provided, filter lines containing it
    if [[ -n "$keyword" ]]; then
        if [[ "$line" == *"$keyword"* ]]; then
            ((count++))
            matches+=("$line")
        fi
    else
        # No keyword: count every line
        ((count++))
        matches+=("$line")
    fi
done < "$log_file"

# Output the results
echo "================================================================================"
echo "                   Git AUDIT - LOG ANALYZER                     "
echo "================================================================================"
printf "Log File: %s\n" "$log_file"
printf "Keyword: %s\n" "${keyword:-<none>}"
printf "Total Matches: %d\n" "$count"
echo "--------------------------------------------------------------------------------"
echo "Last 5 matching entries:"
# Use tail to show the last five entries from the matches array
printf "%s\n" "${matches[@]}" | tail -n 5
echo "================================================================================"
