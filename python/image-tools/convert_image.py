import os
from PIL import Image

# Directories
input_folder = 'input'
output_folder = 'converted'

# Ensure the output folder exists
if not os.path.exists(output_folder):
    os.makedirs(output_folder)

# Get list of files in the input folder
files = os.listdir(input_folder)
print(f"These are all of the files in the '{input_folder}' folder: {files}")

# Filter the files to get images with supported formats (jpeg, jpg, and png)
images = [file for file in files if file.lower().endswith(('jpeg', 'jpg', 'png'))]
print(f"These are all of the images in the '{input_folder}' folder: {images}")

# Function to convert images
def convert_image(image_path, image_type, custom_size=1920):
    im = Image.open(image_path)
    im = im.convert('RGB')
    image_name = os.path.splitext(os.path.basename(image_path))[0]  # Get the image name without extension
    print(f"This is the image name: {image_name}")

    output_path = os.path.join(output_folder, f"{image_name}.webp")

    if image_type in ['jpeg', 'jpg', 'png']:
        if im.size[0] > 2400:
            im.thumbnail((custom_size, custom_size))
        im.save(output_path, 'webp')  # Save the image as webp format
        print(f"Image saved as {output_path}")
    else:
        raise ValueError("Unsupported image type")

# Iterate over each image in the input folder and convert
for image in images:
    image_path = os.path.join(input_folder, image)

    if image.lower().endswith(('jpeg', 'jpg')):
        convert_image(image_path, image_type='jpeg')
    elif image.lower().endswith('png'):
        convert_image(image_path, image_type='png')
    else:
        raise ValueError("Invalid image format")
