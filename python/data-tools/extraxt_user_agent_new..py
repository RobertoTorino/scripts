import re

# Open the input text file
with open('output.csv', 'r') as infile, open('output.txt', 'w') as outfile:
    # Loop through each line in the input file
    for line in infile:
        # Extract the first match starting with '(' and ending with ';'
        match = re.search(r'\(([^;]+;)', line)

        if match:
            # Write the extracted part to the output file
            outfile.write(match.group(1) + '\n')
