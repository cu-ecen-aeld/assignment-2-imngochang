#!/bin/bash

# Check that exactly 2 arguments are provided
if [ "$#" -ne 2 ]; then
    echo "Error: Expected 2 arguments."
    exit 1
fi

filesdir="$1"
searchstr="$2"

# Check that filesdir is a directory
if [ ! -d "$filesdir" ]; then
    echo "Error: $filesdir is not a directory."
    exit 1
fi

# Count files and matching lines
file_count=$(find "$filesdir" -type f | wc -l)
match_count=$(grep -r -o "$searchstr" "$filesdir" | wc -l)

echo "The number of files are $file_count and the number of matching lines are $match_count"