# === Configuration ===
$magick = "C:\Program Files\ImageMagick-7.1.1-Q16-HDRI\magick.exe"
$sourceFolder = "C:\_convert_ico"

# Check that folder exists
if (-not (Test-Path $sourceFolder)) {
    Write-Error "Source folder '$sourceFolder' does not exist."
    exit
}

# === Get all images (simple, reliable way) ===
$images = Get-ChildItem -Path $sourceFolder -File | Where-Object {
    $_.Extension -match '\.(png|jpg|jpeg|bmp|tif|tiff)$'
}

if (-not $images) {
    Write-Host "No image files found in '$sourceFolder'."
    exit
}

# === Convert each image ===
foreach ($img in $images) {
    $baseName = [System.IO.Path]::GetFileNameWithoutExtension($img.Name)
    $outputFile = Join-Path $img.DirectoryName "$baseName.ico"

    Write-Host "Converting: $($img.Name) ..."
    & "$magick" $img.FullName -define icon:auto-resize=256 $outputFile

    if (Test-Path $outputFile) {
        Write-Host "Done: $outputFile"
    } else {
        Write-Host "Failed to create: $outputFile"
    }
}

# === Overview ===
Write-Host "`nConversion complete! Here’s what’s now in ${sourceFolder}:"

Get-ChildItem -Path $sourceFolder -File |
        Where-Object { $_.Extension -match '\.(png|jpg|jpeg|bmp|tif|tiff|ico)$' } |
        Sort-Object Directory, Name |
        Format-Table Name, @{Label='Size (KB)';Expression={[math]::Round($_.Length/1KB,1)}}, LastWriteTime
