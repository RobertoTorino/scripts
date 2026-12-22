import os
from PIL import Image
import pyheif

# Directories
input_folder = 'images'
output_folder = 'converted'

# Ensure the output folder exists
if not os.path.exists(output_folder):
    os.makedirs(output_folder)

# Get list of files in the input directory
files = os.listdir(input_folder)
print("These are all of the files in the '{}' folder: {}".format(input_folder, files))

# Filter the files to get images with supported formats
images = [file for file in files if file.lower().endswith(('jpeg', 'png', 'heic'))]
print("These are the images that will be converted: {}".format(images))

# Function to convert .heic to a supported format (e.g., .jpg or .webp)
def convert_heic_to_jpg(image_path, output_path):
    try:
        heif_file = pyheif.read(image_path)
        image = Image.frombytes(
            heif_file.mode,
            heif_file.size,
            heif_file.data,
            "raw",
            heif_file.mode,
            heif_file.stride,
        )

        # Check if the image is in RGBA mode (i.e., contains transparency)
        if image.mode == 'RGBA':
            image = image.convert('RGB')  # Convert to RGB, removing the alpha channel

        image.save(output_path, "JPEG")
    except Exception as e:
        print("Error converting HEIC image: {}".format(e))

# Function to convert images
def convert_image(image_path, image_type, custom_size=1200):
    image_name = os.path.splitext(os.path.basename(image_path))[0]

    # Handle HEIC images separately
    if image_type == 'heic':
        print("Converting HEIC image: {}.{}".format(image_name, image_type))
        output_path = "{}/{}.jpg".format(output_folder, image_name)
        convert_heic_to_jpg(image_path, output_path)
    else:
        print("Converting image: {}.{}".format(image_name, image_type))
        im = Image.open(image_path)
        im = im.convert('RGB')

        if im.size[0] > 2400:
            im.thumbnail((custom_size, custom_size))

        im.save("{}/{}.webp".format(output_folder, image_name), 'webp')

# Iterate over each image and convert
for image in images:
    image_path = os.path.join(input_folder, image)
    if image.lower().endswith('jpeg'):
        convert_image(image_path, image_type='jpeg')
    elif image.lower().endswith('png'):
        convert_image(image_path, image_type='png')
    elif image.lower().endswith('heic'):
        convert_image(image_path, image_type='heic')
    else:
        raise ValueError("Invalid image format: {}".format(image))
