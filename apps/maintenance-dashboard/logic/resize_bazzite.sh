#!/usr/bin/env bash

echo "Resizes all images it finds in a folder and its sub-folders."
echo "Resized images are placed in a 'resized' folder."
echo

echo "Start resizing..."

folder="_resize"
resized_folder="resized"

find "$folder" -type f \( \
    -iname "*.jpg" -o \
    -iname "*.jpeg" -o \
    -iname "*.png" -o \
    -iname "*.gif" \
\) -print0 |
while IFS= read -r -d '' image_full_path; do

    filename=$(basename "$image_full_path")
    source_folder=$(dirname "$image_full_path")

    # Don't process images already inside a "resized" folder
    if [ "$(basename "$source_folder")" = "$resized_folder" ]; then
        continue
    fi

    destination_folder="$source_folder/$resized_folder"
    destination_full_path="$destination_folder/$filename"

    mkdir -p "$destination_folder"

    echo "Resizing: $image_full_path"

    magick "$image_full_path" \
        -resize '512>' \
        "$destination_full_path"

done

echo
echo "Resized images:"
echo

if [ -d "$folder/$resized_folder" ]; then
    cd "$folder/$resized_folder" || exit 1
    ls -al
fi

echo
echo "Done!"
echo "✨ ✨ ✨ ✨"