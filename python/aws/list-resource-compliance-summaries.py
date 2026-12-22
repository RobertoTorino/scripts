import os
import boto3
import json
from datetime import datetime


ssm_client = boto3.client('ssm')

# Make the API call
response = ssm_client.list_resource_compliance_summaries(
    Filters=[
        {
            'Key': 'ComplianceType',
            'Values': [
                'Patch',
            ],
            'Type': 'EQUAL'
        },
    ],
)

# Convert the response to a JSON-formatted string
response_str = json.dumps(response, indent=4, sort_keys=True, default=str)

# Get the current timestamp
timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")

# Get the current working directory
current_directory = os.getcwd()

# Construct the output file name with a date-time prefix
output_file_name = f"compliance_resource_summaries_{timestamp}.json"
output_file_path = os.path.join(current_directory, output_file_name)

# Save the response to a text file with the date-time prefix
with open(output_file_path, 'w') as text_file:
    text_file.write(response_str)

print(f"Output saved to: {output_file_path}")
