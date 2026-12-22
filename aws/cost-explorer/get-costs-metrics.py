import boto3

try:
    import simplejson as json
except ValueError:
    import json

pricing_client = boto3.client('pricing', region_name='us-east-1')

response = pricing_client.describe_services(ServiceCode='AmazonCloudWatch')

attribute_names = response['Services'][0]['AttributeNames']

print(attribute_names)

