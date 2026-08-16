#!/bin/bash

# Check that exactly 2 arguments are provided
if [ "$#" -ne 2 ]; then
    echo "Error: Expected 2 arguments: writefile and writestr"
    exit 1
fi

writefile="$1"
writestr="$2"

# Create the parent directory if it doesn't exist
parent_dir=$(dirname "$writefile")

if [ ! -d "$parent_dir" ]; then
    mkdir -p "$parent_dir"
fi

# Write the string to the file, overwriting existing content
if ! echo "$writestr" > "$writefile"; then
    echo "Error: Could not create file $writefile"
    exit 1
fi

exit 0