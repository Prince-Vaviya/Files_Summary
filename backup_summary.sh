#!/bin/bash

# Check if a directory argument is provided
if [ -z "$1" ]; then
    echo "Error: Provide path to backup directory"
    exit 1
fi

DIR="$1"

# Check if the directory exists
if [ ! -d "$DIR" ]; then
    echo "Error: Directory '$DIR' does not exist."
    exit 1
fi

# Check if the directory is empty
if [ -z "$(ls -A "$DIR")" ]; then
    echo "Message: Directory '$DIR' is empty."
    exit 0
fi

# Get current time in epoch seconds
CURRENT_TIME=$(date +%s)

# Change the directory
cd "$DIR" || exit 1

# Process files using find and awk.

find . -maxdepth 1 -type f -exec stat -f "%m %N" {} + | awk -v now="$CURRENT_TIME" '
BEGIN {
    printf "%-20s %-15s %-10s\n", "FileName", "Age(days)", "Action"
    printf "------------------------------------\n"
    keep_count = 0
    delete_count = 0
}
{
    mtime = $1

    filename = $2

    diff = now - mtime
    age = int(diff / 86400)
    
    if (age <= 7) {
        action = "Keep"
        keep_count++
    } else {
        action = "Delete"
        delete_count++
    }
    
    printf "%-20s %-15d %-10s\n", filename, age, action
}
END {
    print ""  # Empty line
    printf "Summary: %d files kept, %d files marked for deletion\n", keep_count, delete_count
}
'
