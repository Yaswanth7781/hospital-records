#!/bin/bash

# Define the target directory
target_directory="/home/yaswanth90325/hospital"

# Initialize file counter
file_count=0

# Check if the target is a valid directory
if [ -d "$target_directory" ]; then
    # Change to the target directory to simplify the loop
    cd "$target_directory" || exit 1 # Exit if cd fails

    # Loop through all items in the current directory
    for item in *; do
        # Check if the item is a regular file
        if [ -f "$item" ]; then
            file_count=$((file_count + 1))
        fi
    done

    # Return to the original directory (optional, but good practice)
    cd - > /dev/null

    echo "Number of files in '$target_directory': $file_count"
else
    echo "Error: '$target_directory' is not a valid directory."
fi
