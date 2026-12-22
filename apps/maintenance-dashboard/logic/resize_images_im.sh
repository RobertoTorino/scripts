#!/bin/sh

echo "Resizes all the images it finds in a folder (and its sub-folders)
Resized image(s) are placed in the /resized folder in the same folder as the original image

Install ImageMagick: https://imagemagick.org/script/download.php
ImageMagick preserves more quality when compared to sips.
Convert image.jpg -resize '2000x2000^>' image-resized.jpg
The 2000x2000^ resizes the image so that its shortest side is at least 2000 pixels.

Example:
6000x4000 → 3000x2000
4000x6000 → 2000x3000

The > character prevents it from acting upon images that would be up-scaled, and as a result:
600x400 → 600x400
8000x1500 → 8000x1500 "
# cd || exit

echo
echo "Start resizing..."
# You can use "." to target the folder in which you are running the script for example
folder="_resize"
resized_folder="resized"

all_images=$(find -E $folder -iregex ".*\.(jpg|gif|png|jpeg)")

while read -r image_full_path; do
    filename=$(basename "$image_full_path");
    source_folder=$(dirname "$image_full_path");
    destination_folder=$source_folder"/$resized_folder/";
    destination_full_path=$destination_folder$filename;

    if [ -n "$image_full_path" ] && [ "$image_full_path" != " " ] &&
        # do not resize images inside a folder that was already resized
        [ "$(basename "$source_folder")" != "$resized_folder" ]; then

        mkdir "$destination_folder";
        # resize to width in pixels:
        convert "$image_full_path" -resize '512>' "$destination_full_path";

    fi

done <<< "$all_images"

echo "we found the following images: "
cd ./,,/_resize/resized || exit

ls -al

echo
echo "Done!"
echo  "✨ ✨ ✨ ✨ "
