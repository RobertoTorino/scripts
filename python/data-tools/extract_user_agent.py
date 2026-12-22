import re
import csv

# Open the input CSV file
with open('event3.csv', 'r') as infile, open('output.csv', 'w', newline='') as outfile:
    reader = csv.reader(infile)
    writer = csv.writer(outfile)

    # Write the header row to the output file
    writer.writerow(['Extracted Data'])

    # Skip the header of the input file
    next(reader)

    # Loop through each row in the input CSV file
    for row in reader:
        user_agent = row[2]  # Assuming the user agent is in the first column

        # Extract the text between parentheses
        matches = re.findall(r'\(.*?\)', user_agent)

        # Write the matches to the output file (concatenating all matches if needed)
        writer.writerow(['; '.join(matches)])  # Concatenate matches with a semicolon if multiple
