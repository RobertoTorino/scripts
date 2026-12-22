#!/usr/bin/env bash

# === Configuration ===
sourceFolder="_convert_ico"

# ImageMagick 7
magick="magick"

# === Check that folder exists ===
if [ ! -d "$sourceFolder" ]; then
    echo "ERROR: Source folder '$sourceFolder' does not exist."
    exit 1
fi

# === Get all images ===
mapfile -d '' images < <(
    find "$sourceFolder" -maxdepth 1 -type f \
        \( \
            -iname "*.png" -o \
            -iname "*.jpg" -o \
            -iname "*.jpeg" -o \
            -iname "*.bmp" -o \
            -iname "*.tif" -o \
            -iname "*.tiff" \
        \) \
        -print0
)

if [ "${#images[@]}" -eq 0 ]; then
    echo "No image files found in '$sourceFolder'."
    exit 0
fi

# === Convert each image ===
for image in "${images[@]}"; do

    filename=$(basename "$image")
    baseName="${filename%.*}"
    outputFile="$sourceFolder/$baseName.ico"

    echo "Converting: $filename ..."

    if "$magick" "$image" \
        -define icon:auto-resize=256 \
        "$outputFile"; then

        if [ -f "$outputFile" ]; then
            echo "Done: $outputFile"
        else
            echo "Failed to create: $outputFile"
        fi

    else
        echo "ERROR converting: $filename"
    fi

done

# === Overview ===
echo
echo "Conversion complete! Here's what's now in:"
echo "$sourceFolder"
echo

printf "%-40s %12s %s\n" "Name" "Size (KB)" "Last Modified"
printf '%-40s %12s %s\n' \
    "----------------------------------------" \
    "------------" \
    "-------------------"

find "$sourceFolder" -maxdepth 1 -type f \
    \( \
        -iname "*.png" -o \
        -iname "*.jpg" -o \
        -iname "*.jpeg" -o \
        -iname "*.bmp" -o \
        -iname "*.tif" -o \
        -iname "*.tiff" -o \
        -iname "*.ico" \
    \) \
    -printf '%f\t%s\t%TY-%Tm-%Td %TH:%TM:%TS\n' |
    sort