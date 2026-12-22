# resize_images_im.ps1

$folder = "C:\_resize"
$resizedFolder = "resized"

Write-Host ""
Write-Host "Start resizing..."

# Define the image types to find
$imageExtensions = "*.jpg", "*.jpeg", "*.png", "*.gif"
$imageFiles = Get-ChildItem -Path $folder -Include $imageExtensions -Recurse -File

foreach ($image in $imageFiles) {
    $sourceFolder = $image.DirectoryName
    $destinationFolder = Join-Path $sourceFolder $resizedFolder
    $destinationFullPath = Join-Path $destinationFolder $image.Name

    # Skip already resized folders
    if ($image.Directory.Name -ne $resizedFolder) {
        if (-not (Test-Path $destinationFolder)) {
            New-Item -ItemType Directory -Path $destinationFolder | Out-Null
        }

        # Resize the image using ImageMagick
        & "C:\Program Files\ImageMagick-7.1.2-Q16-HDRI\magick.exe" "$($image.FullName)" -resize '128>' "$destinationFullPath"

    }
}

Write-Host "`nWe found the following resized images:"
$finalResizedFolders = Get-ChildItem -Path $folder -Recurse -Directory -Filter $resizedFolder

foreach ($resized in $finalResizedFolders) {
    Get-ChildItem -Path $resized.FullName
}
