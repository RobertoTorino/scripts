import csv
import json
import os

input_folder = 'input'
output_folder = '_output'

# Get a list of CSV files in the input folder
input_files = [f for f in os.listdir(input_folder) if f.endswith('.csv')]

# Prompt the user to choose files for conversion
print("Select files to convert:")
for i, file in enumerate(input_files, start=1):
    print(f"{i}. {file}")

user_choice = input("Enter the file number(s) separated by commas (e.g., 1,2) or press Enter to convert all: ")

if user_choice:
    selected_file_indices = [int(index) - 1 for index in user_choice.split(',') if index.strip().isdigit()]
    selected_files = [input_files[i] for i in selected_file_indices]
else:
    selected_files = input_files

for input_file in selected_files:
    # Input and _output file paths
    input_path = os.path.join(input_folder, input_file)
    output_file = input_file.replace('.csv', '_modified.json')
    output_path = os.path.join(output_folder, output_file)

    # Read CSV and convert to JSON
    csv_data = []
    with open(input_path, 'r', encoding='utf-8-sig') as csv_file:  # Use utf-8-sig to remove BOM
        csv_reader = csv.DictReader(csv_file)
        for row in csv_reader:
            csv_data.append(row)

    # Save JSON object to a file
    with open(output_path, 'w') as json_file:
        json.dump(csv_data, json_file, indent=2)

    print(f"Conversion successful. JSON file saved at: {output_path}")
