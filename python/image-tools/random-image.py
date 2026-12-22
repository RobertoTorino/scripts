import os
import numpy as np
from PIL import Image, ImageEnhance, ImageFilter, ImageOps


def generate_border(image_size, border_size=10):
    # Create an image with a unique border
    border_image = Image.new('RGB', (image_size[0] + 1 * border_size, image_size[1] + 2 * border_size), (255, 255, 255))  # White background
    border_image = border_image.filter(ImageFilter.CONTOUR)  # Apply a filter to create a unique border
    return border_image


def enhance_color(image, factor=1.5):
    # Enhance color saturation
    enhancer = ImageEnhance.Color(image)
    return enhancer.enhance(factor)


def apply_neon_effect(image, color_factor=1.5, neon_factor=2.0):
    # Convert the image to RGB mode if it's not in RGB
    if image.mode != 'RGB':
        image = image.convert('RGB')

    # Enhance color before applying neon effect
    enhanced_image = enhance_color(image, color_factor)

    # Apply a neon effect by creating a glowing outline
    neon_image = ImageOps.invert(enhanced_image.filter(ImageFilter.CONTOUR))

    # Adjust the intensity of the neon effect
    neon_image = ImageEnhance.Brightness(neon_image).enhance(neon_factor)

    # Ensure the neon image has an alpha channel
    if neon_image.mode != 'RGBA':
        neon_image = neon_image.convert('RGBA')

    # Remove alpha channel before saving as JPEG
    neon_image = neon_image.convert('RGB')

    return neon_image


def apply_gold_effect(image, color_factor=1.5):
    # Convert the image to RGB mode if it's not in RGB
    if image.mode != 'RGB':
        image = image.convert('RGB')

    # Enhance color saturation with a golden tint
    golden_image = ImageEnhance.Color(image).enhance(color_factor)
    golden_image = ImageEnhance.Contrast(golden_image).enhance(1.2)  # Increase contrast for a more golden look

    return golden_image


def apply_platinum_silver_effect(image, color_factor=1.5):
    # Convert the image to RGB mode if it's not in RGB
    if image.mode != 'RGB':
        image = image.convert('RGB')

    # Desaturate the image for a platinum/silver look
    desaturated_image = ImageOps.grayscale(image)
    desaturated_image = ImageEnhance.Color(desaturated_image).enhance(color_factor)

    return desaturated_image


def augment_image(image_path, output_folder, num_variations=5, border_size=10, neon_color_factor=1.5, neon_effect_factor=2.0):
    # Create _output folder if it doesn't exist
    os.makedirs(output_folder, exist_ok=True)

    # Process all images in the folder
    image_list = [filename for filename in os.listdir(image_path) if filename.endswith(('.png', '.jpg', '.jpeg'))]

    for filename in image_list:
        file_path = os.path.join(image_path, filename)

        # Open the image
        img = Image.open(file_path)

        for i in range(num_variations):
            # Randomly apply augmentation techniques with adjusted parameters
            rotation_angle = np.random.uniform(-30, 30)  # Limit rotation to a maximum of 30 degrees

            # Ensure the image is not upside down
            if 90 > rotation_angle > 0 or -90 < rotation_angle < 0:
                img_augmented = img.rotate(rotation_angle)
            else:
                img_augmented = img.rotate(rotation_angle + 180)

            img_augmented = img_augmented.transpose(Image.FLIP_LEFT_RIGHT) if np.random.choice([True, False]) else img_augmented  # Random horizontal flip
            img_augmented = img_augmented.resize((img.width + np.random.randint(-50, 50), img.height + np.random.randint(-50, 50)))  # Increase the range of zoom
            img_augmented = ImageEnhance.Brightness(img_augmented).enhance(np.random.uniform(0.3, 1.7))  # Increase the range of brightness
            img_augmented = ImageEnhance.Contrast(img_augmented).enhance(np.random.uniform(0.3, 1.7))  # Increase the
            # range of contrast

            # Apply effects
            img_augmented_neon = apply_neon_effect(img_augmented, neon_color_factor, neon_effect_factor)
            img_augmented_gold = apply_gold_effect(img_augmented, color_factor=np.random.uniform(1.2, 1.5))
            img_augmented_platinum_silver = apply_platinum_silver_effect(img_augmented, color_factor=np.random.uniform(0.8, 1.2))

            # Generate a unique border for each augmented image
            border_img = generate_border((img_augmented.width, img_augmented.height), border_size)

            # Paste the augmented image onto the border
            border_img.paste(img_augmented, (border_size, border_size))

            # Modify the _output filename to include "modified"
            output_filename = f"{os.path.splitext(filename)[0]}_modified_{i + 1}.jpg"

            # Save the augmented image with unique border
            output_path = os.path.join(output_folder, output_filename)
            border_img.save(output_path)

            # Save the augmented image with neon effect
            output_filename_neon = f"{os.path.splitext(filename)[0]}_modified_neon_{i + 1}.jpg"
            output_path_neon = os.path.join(output_folder, output_filename_neon)
            img_augmented_neon.save(output_path_neon)

            # Save the augmented image with gold effect
            output_filename_gold = f"{os.path.splitext(filename)[0]}_modified_gold_{i + 1}.jpg"
            output_path_gold = os.path.join(output_folder, output_filename_gold)
            img_augmented_gold.save(output_path_gold)

            # Save the augmented image with platinum/silver effect
            output_filename_platinum_silver = f"{os.path.splitext(filename)[0]}_modified_platinum_silver_{i + 1}.jpg"
            output_path_platinum_silver = os.path.join(output_folder, output_filename_platinum_silver)
            img_augmented_platinum_silver.save(output_path_platinum_silver)


if __name__ == "__main__":
    input_image_path = "_image/"
    output_folder_path = "_image/output"
    augment_image(input_image_path, output_folder_path, num_variations=5, neon_color_factor=1.5, neon_effect_factor=2.0)

# Activate your virtual environment and install the required packages as follows: Navigate to the directory where
# your virtual environment is located. If it's named "venv" and located in your project's root directory, you can use
# the following commands in the terminal, assuming that _python is your projects directory.: cd _python source
# .venv/bin/activate Once your virtual environment is activated, you can install the required packages using pip: pip
# install numpy Pillow After the installation is complete, you can run your Python script within the activated
# virtual environment: python your_script.py Remember to activate the virtual environment every time you want to work
# on your project, and deactivate it when you're done. This will return you to the system's default Python
# environment. Recreate the Virtual Environment: Delete the existing virtual environment (if you made significant
# changes) and recreate it: rm -rf /Users/wolf003/_demos/dashboard/_python/.venv
# /opt/homebrew/opt/python@3.12/bin/python3.12 -m venv /Users/wolf003/_demos/dashboard/_python/.venv

# Activate the virtual environment:
# source /Users/wolf003/_demos/dashboard/_python/.venv/bin/activate

# To deactivate the virtual environment, simply run:
# deactivate
