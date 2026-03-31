#!/bin/bash
# Author: THAKURabhinavv (24BCE11429)
# ------------------------------------------------------------
# 05-manifesto.sh
# Interactive script that asks the user three questions,
# builds a personalized Open Source manifesto paragraph,
# and appends it to a text file named after the current user.
# ------------------------------------------------------------

# Prompt 1: Favorite open source project
read -p "1) What is your favorite open source project? " fav_project

# Prompt 2: Why do you contribute to open source?
read -p "2) Why do you contribute to open source? " contribution_reason

# Prompt 3: Your vision for the future of open source
read -p "3) What is your vision for the future of open source? " vision

# Construct the manifesto paragraph
manifesto="I, $USER, am passionate about $fav_project because $contribution_reason. My vision for the future of open source is $vision."

# Define the output file name (e.g., THAKURabhinavv_manifesto.txt)
output_file="${USER}_manifesto.txt"

# Append the paragraph to the file, creating it if it does not exist
echo "$manifesto" >> "$output_file"

# Inform the user
echo "Your manifesto has been saved to $output_file"
