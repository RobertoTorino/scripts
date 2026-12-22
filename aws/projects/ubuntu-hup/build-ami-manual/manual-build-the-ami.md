## Manual build your Custom Ubuntu AMI
#### 1 - Before recreating a custom image remove all previous resources:
* The parameter store entry.
* The previous Custom AMI.
* The volume.
* The snapshot.
* The Cloudwatch loggroup.
Choose between the AWS CLI or the AWS console for deletion:
From Systems manager/Parameter store, select this parameter, Custom/Ubuntu/AMI-ID, and then on the top right: Delete.
```
aws ssm delete-parameter --name Custom/Ubuntu/AMI-ID
```
From EC2/AMI, select the correct AMI and click on it the on the top right side, Actions/Deregister AMI, you have to confirm the deletion including the deletion of the attachecd volume.
```
aws ec2 deregister-image --image-id <CUSTOM-IMAGE_ID>
```
From EC2/Snapshots, select the correct snapshot(s), then on the top right: Actions/Delete snapshot.
```
aws ec2 delete-snapshot --snapshot-id <CUSTOM_SNAPSHOT_ID>
```
From Cloudwatch/Log groups select the correct loggroup(s) then on the top right: Actions/Delete log group(s).
```
aws logs delete-log-group --log-group-name "/aws/ec2/paradise-ubuntu-node-logs-<INSTANCE-ID>"
```
#### 2 - Launch an EC2 instance with this AMI: "/aws/service/canonical/ubuntu/server/24.04/stable/current/amd64/hvm/ebs-gp3/ami-id".
#### 3 - In the AWS console connect to the instance with SSH, Direct Connect or SSM.
#### 4 - Install the required Software on the instance by creating and running the following setup script:
Copy the file `setup-ubuntu-node.sh` to the instance and change the permissions to executable or create a new file:
```
sudo nano setup-ubuntu-node.sh
```
Copy the content of the file "scripts/setup-ubuntu-node.sh" into the file: "setup-ubuntu-node.sh", save the file and then change the permissions to make the file executable:
```
sudo chmod +x setup-ubuntu-node.sh
```
Run the setup script with:
```
sudo ./setup-ubuntu-node.sh
```
Remove the set up script:
```
sudo rm setup-ubuntu-node.sh
```

#### 5 - Now create the custom image (AWS CLI required)
You need the instance id for this operation:
```
aws ec2 create-image \
--instance-id <YOUR_INSTANCE_ID> \
--name "Custom-Ubuntu-AMI-For-Paradise" \
--description "Custom Ubuntu AMI with the AWS CLIv2 and the CloudWatch Agent" \
--tag-specifications 'ResourceType=image,Tags=[{Key=Application,Value=Paradise},{Key=Stage,Value=PROD},{Key=Squad,Value=Distributie Squad}]'
```

#### 6 - Store the custom AMI ID in the Systems manager/Parameter Store
You need the AMI id for this operation:
```
aws ssm put-parameter \
--name "/custom/ubuntu/ami-id" \
--description "Custom Ubuntu AMI ID for Paradise" \
--type "String" \
--value "<YOUR_AMI_ID>" \
--tags "Key=Application,Value=Paradise" "Key=Stage,Value=PROD" "Key=Squad,Value=Distributie Squad"
```

#### 7 - Test the node
Copy the file `test-ubuntu-node.sh` to the instance and change the permissions to executable or create a new file:
```
sudo nano test-ubuntu-node.sh
```
Copy the content of the file "scripts/test-ubuntu-node.sh" into the file: "test-node.sh".
Change the permissions to make the script executable:
```
sudo chmod 755 test-ubuntu-node.sh
```
Run the test script with:
```
sudo ./test-ubuntu-node.sh
```
Logs are stored on the instance in: "node-test-results.log". To check the logs open the log file with:
```
nano node-test-results.log
```
We use the same procedure to test all newly created nodes. 
