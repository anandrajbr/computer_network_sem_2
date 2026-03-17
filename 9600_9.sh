#!/bin/bash

# Check if filename is provided
if [ $# -ne 1 ]; then
    echo "Usage: $0 <filename>"
    exit 1
fi

file="$1"

# Check if file exists
if [ ! -f "$file" ]; then
    echo "Error: File '$file' not found!"
    exit 1
fi

# Count lines and words
lines=$(wc -l < "$file")
words=$(wc -w < "$file")

echo "File: $file"
echo "Number of lines: $lines"
echo "Number of words: $words"
