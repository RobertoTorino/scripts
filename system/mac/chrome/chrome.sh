#!/bin/cli-help

#cd || exit
#/Applications/Google\ Chrome.app/Contents/MacOS/Google\ Chrome --kiosk


# The --print-to-pdf flag saves the target page as a PDF named _output.pdf in the current working directory.
# /Applications/Google\ Chrome.app/Contents/MacOS/Google\ Chrome --headless=new --print-to-pdf --virtual-time-budget=42000 https://mathiasbynens.be/demo/time
# /Applications/Google\ Chrome.app/Contents/MacOS/Google\ Chrome --headless=new --dump-dom https://mathiasbynens.be/demo/time
# /Applications/Google\ Chrome.app/Contents/MacOS/Google\ Chrome --headless=new --screenshot --window-size=412,892  https://mathiasbynens.be/demo/time
# chrome --headless=new --print-to-pdf --no-pdf-header-footer https://developer.chrome.com/
# chrome --headless=new --print-to-pdf --timeout=5000 https://mathiasbynens.be/demo/time
# chrome --headless=new --print-to-pdf --virtual-time-budget=5000 https://mathiasbynens.be/demo/time
/Applications/Google\ Chrome.app/Contents/MacOS/Google\ Chrome --headless=new --remote-debugging-port=0 https://developer.chrome.com/
# chrome://inspect
# click the Configure… button
# enter the IP address and port number from the WebSocket URL.
# In the above example, I entered 127.0.0.1:60926.
# Click Done and you should see a Remote Target appear with all its tabs and other targets listed below.
# Click inspect and you now have access to Chrome DevTools inspecting the remote Headless target, including a live view of the page!
# 127.0.0.1:59339


# find browser: /System/Library/Frameworks/CoreServices.framework/Versions/A/Frameworks/LaunchServices.framework/Versions/A/Support/lsregister -dump | grep -i "google chrome"
# find browser: /System/Library/Frameworks/CoreServices.framework/Versions/A/Frameworks/LaunchServices.framework/Versions/A/Support/lsregister -dump | grep -i "thorium"

AWS CloudTrail,
AWS Config,
AWS Cost Explorer,
AWS Key Management Service,
AWS Lambda,
AWS Secrets Manager,
AWS Security Hub,
AWS Step Functions,
AWS Systems Manager,
AWS Transfer Family,Amazon DynamoDB,
Amazon EC2 Container Registry (ECR),
#EC2 - Other,
Amazon Elastic Compute Cloud - Compute,
Amazon Elastic Container Service for Kubernetes,
Amazon Elastic Load Balancing,
Amazon GuardDuty,
Amazon Relational Database Service,
Amazon Route 53,
Amazon Simple Notification Service,
Amazon Simple Queue Service,
Amazon Simple Storage Service,
Amazon Virtual Private Cloud,
AmazonCloudWatch,
#CloudWatch Events,
#Tax

Filtered labels:
CloudTrail,
Config,
Cost Explorer,
Key Management Service,
Lambda,
Secrets Manager,
Security Hub,
Step Functions,
Systems Manager,
Transfer Family,
DynamoDB,
EC2 Container Registry (ECR),
EC2 - Other,
Elastic Compute Cloud - Compute,
Elastic Container Service for Kubernetes,
Elastic Load Balancing,GuardDuty,
Relational Database Service,
Route 53,
Simple Notification Service,
Simple Queue Service,
Simple Storage Service,
Virtual Private Cloud,
AmazonCloudWatch,
CloudWatch Events,
Tax
