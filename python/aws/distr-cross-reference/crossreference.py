import json

# Compare 2 .json files and enrich the main file with extra data from the secondary file.
# Lambda details file with loggroups but without the stored bytes, which is useful to check if there are any logs written.
# Log details file which contains the same loggroups including the stored bytes details.
# After the files have been processed the lambda details file has the stored byte size integrated with the key "LogGroupSize".

# Load the JSON data from the files
with open('DISTRIBUTIE-769369456184_lambda.json') as f1:
    data = json.load(f1)
    functions = data.get("Functions", [])  # Get the list of functions

with open('DISTRIBUTIE-769369456184_logs.json') as f2:
    log_groups = json.load(f2)

# Ensure that both loaded files are lists
if not isinstance(functions, list):
    raise ValueError("Expected 'functions' data to be a list")
if not isinstance(log_groups, list):
    raise ValueError("Expected 'log_groups' data to be a list")

# Create a dictionary for quick lookup of log group sizes by logGroupName
log_group_size_map = {lg['logGroupName']: lg['storedBytes'] for lg in log_groups}

# Iterate through the functions and match with log group sizes
for function in functions:
    if isinstance(function, dict):  # Ensure that each item is a dictionary
        log_group_name = function.get('LoggingConfig', {}).get('LogGroup')
        if log_group_name and log_group_name in log_group_size_map:
            function['LogGroupSize'] = log_group_size_map[log_group_name]
        else:
            function['LogGroupSize'] = None  # Or set to 0 if you prefer

# Save the updated functions list back into the original structure
updated_data = {"Functions": functions}

with open('DISTRIBUTIE-769369456184_details..json', 'w') as outfile:
    json.dump(updated_data, outfile, indent=2)

print("Updated JSON with log group sizes saved to 'DISTRIBUTIE-769369456184_details_with_logsize.json'")
