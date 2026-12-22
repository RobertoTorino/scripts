# Media Scripts

#### Remove EXIF Data
```shell
#### Images/Pictures: remove exif data
```shell
# get exif info
magick identify -format "%[EXIF:*]" boek.jpg | \sed 's/\(.\{46\}\).*/\1/' | column -c 110

# remove exif info
convert boek.jpg -strip result_boek.jpg
```

#### Convert To GIF
```shell
#!/bin/sh

# FFmpeg
# The fps option sets the frames per second.
# The scale option defines the width (320 in this example), and the height is automatically adjusted to maintain the aspect ratio.

cd ../../../ || exit
cd Downloads || exit
# ffmpeg -i cdk-demo.mov -vf "fps=60,scale=720:-1:flags=lanczos" -c:v gif output.gif

ffmpeg -y -i dashboard-demo.mov -filter_complex "fps=15,split[v1][v2]; [v1]palettegen=stats_mode=full [palette]; [v2][palette]paletteuse=dither=sierra2_4a" -vsync 0 cdk-demo.gif
```

#### Convert Image To Webp Format
```shell
cwebp "input" -o "output.webp"
```

#### Resize Images With ImageMagick
Resizes all the images it finds in a folder (and its sub-folders).              
Resized image(s) are placed in the /resized folder in the same folder as the original image.
ImageMagick preserves more quality when compared to sips.                   

> Example:     
> Convert image.jpg -resize '2000x2000^>' image-resized.jpg.
> The 2000x2000^ resizes the image so that its shortest side is at least 2000 pixels.
> 
> 6000x4000 → 3000x2000                 
> 4000x6000 → 2000x3000
> 
> The > character prevents it from acting upon images that would be up-scaled, and as a result:             
> 600x400 → 600x400             
> 8000x1500 → 8000x1500             

```shell
#!/bin/cli-help

cd || exit

echo
echo "Start resizing..."
folder="_resize" # You can use "." to target the folder in which you are running the script for example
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
        convert "$image_full_path" -resize '1000^>' "$destination_full_path";

    fi

done <<< "$all_images"

echo "we found the following images: "
cd _resize/resized || exit

ls -a

echo
echo "Done!"
echo  "✨ ✨ ✨ ✨ "
```

#### Resize with SIPS
```shell
#!/bin/cli-help
# resizes all the images it finds in a folder (and its sub-folders)
# resized image(s) are placed in the /resized folder in the same folder as the original image
# Usage: > ./resize_images.sh

folder="resize_source" # You can use "." to target the folder in which you are running the script for example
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
        sips -Z 400 "$image_full_path" --out "$destination_full_path";

    fi

done <<< "$all_images"
```












