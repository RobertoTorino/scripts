
LVK-POC-LINUX-AMI-BACKUP

aws ec2 modify-image-attribute \
    --image-id ami-06751d540961ed01c \
    --launch-permission "Add=[{UserId=314842100699}]"



LVK-POC-WINDOWS-AMI-BACKUP

ami-08de8058b71badd11
aws ec2 modify-image-attribute \
    --image-id ami-08de8058b71badd11 \
    --launch-permission "Add=[{UserId=314842100699}]"
