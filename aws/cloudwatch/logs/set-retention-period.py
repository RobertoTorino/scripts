from boto3 import client

client = client('logs')

response = client.describe_log_groups()

newlist = []

for logs in response['logGroups']:
    newlist.append(logs['logGroupName'])

print("Log group name is appended in newlist as follows")
print(newlist)

for logs in newlist:
    log = newlist.count("aws")

print(log)
