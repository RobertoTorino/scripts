#!/bin/bash

echo "Searching and deleting all .DS_Store files..."

cd

# Use sudo to access protected directories
sudo find / -name .DS_Store -type f -not -path "/System/*" -not -path "/Volumes/*" -not -path "/private/var/*" -delete 2>/dev/null

echo "All .DS_Store files have been removed (except protected system paths)."
