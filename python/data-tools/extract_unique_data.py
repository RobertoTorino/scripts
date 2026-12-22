import json
from collections import defaultdict

# Load your JSON data (replace 'your_file.json' with the path to your actual JSON file)
with open('details.json') as f:
    data = json.load(f)

# Create dictionaries to store email information
email_count = defaultdict(int)
email_to_sub = defaultdict(list)

# Iterate through the users and collect email and sub info
for user in data['Users']:
    email = None
    sub = None
    for attr in user['Attributes']:
        if attr['Name'] == 'email':
            email = attr['Value']
            email_count[email] += 1
        if attr['Name'] == 'sub':
            sub = attr['Value']
    # Only add to email_to_sub if both email and sub are found
    if email and sub:
        email_to_sub[email].append(sub)

# Separate unique, duplicate emails and their sub values
duplicate_emails = {}
unique_emails = {}

for email, count in email_count.items():
    if count > 1:
        duplicate_emails[email] = email_to_sub[email]  # list of sub values for duplicates
    else:
        unique_emails[email] = email_to_sub[email][0]  # a single sub value for unique emails

# Write results to files
with open('duplicate_emails_with_sub.json', 'w') as f:
    json.dump(duplicate_emails, f, indent=4)

with open('unique_emails_with_sub.json', 'w') as f:
    json.dump(unique_emails, f, indent=4)

print("Results have been written to 'duplicate_emails_with_sub.json' and 'unique_emails_with_sub.json'.")

# import json
# from collections import defaultdict
#
# # Load your JSON data (replace 'your_file.json' with the path to your actual JSON file)
# with open('details.json') as f:
#     data = json.load(f)
#
# # Categories for UserStatus and Enabled
# force_change_password_users = []
# external_provider_users = []
# confirmed_users = []
# enabled_true_users = []
# enabled_True_users = []
# enabled_na_users = []
#
# # Helper function to extract relevant fields
# def extract_user_info(user):
#     email = None
#     sub = None
#     for attr in user['Attributes']:
#         if attr['Name'] == 'email':
#             email = attr['Value']
#         if attr['Name'] == 'sub':
#             sub = attr['Value']
#     # Only return essential information
#     return {
#         'Username': user['Username'],
#         'email': email,
#         'sub': sub,
#         'UserStatus': user.get('UserStatus', 'N/A'),
#         'Enabled': user.get('Enabled', 'N/A')
#     }
#
# # Iterate through the users and categorize based on UserStatus and Enabled
# for user in data['Users']:
#     user_info = extract_user_info(user)
#     user_status = user.get('UserStatus', 'N/A')
#     enabled = user.get('Enabled', 'N/A')
#
#     # Categorize based on UserStatus
#     if user_status == "FORCE_CHANGE_PASSWORD":
#         force_change_password_users.append(user_info)
#     elif user_status == "EXTERNAL_PROVIDER":
#         external_provider_users.append(user_info)
#     elif user_status == "CONFIRMED":
#         confirmed_users.append(user_info)
#
#     # Categorize based on Enabled
#     if enabled == True:
#         enabled_True_users.append(user_info)
#     elif enabled == "true":
#         enabled_true_users.append(user_info)
#     elif enabled == 'N/A':
#         enabled_na_users.append(user_info)
#
# # Write results to files for UserStatus categories
# with open('output/force_change_password_users.json', 'w') as f:
#     json.dump(force_change_password_users, f, indent=4)
#
# with open('output/external_provider_users.json', 'w') as f:
#     json.dump(external_provider_users, f, indent=4)
#
# with open('output/confirmed_users.json', 'w') as f:
#     json.dump(confirmed_users, f, indent=4)
#
# # Write results to files for Enabled categories
# with open('output/enabled_true_users.json', 'w') as f:
#     json.dump(enabled_true_users, f, indent=4)
#
# with open('enabled_True_users.json', 'w') as f:
#     json.dump(enabled_True_users, f, indent=4)
#
# with open('output/enabled_na_users.json', 'w') as f:
#     json.dump(enabled_na_users, f, indent=4)
#
# print("Results have been written to the respective JSON files.")

