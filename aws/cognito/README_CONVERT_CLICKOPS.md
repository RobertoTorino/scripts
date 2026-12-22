# Cognito: rebuild click-ops with the AWS CDK

### !! IMPORTANT NOTICE !! - It is NOT possible to make changes in an existing Cognito user pool without deleting it first if using code. Changes can ONLY be made in the AWS console!                    

We have to retain the existing users unique ID's while transitioning the Amazon Cognito User Pool to CloudFormation and subsequently to the AWS Cloud Development Kit (CDK).
We can achieve this by importing the existing User Pool into a CloudFormation stack so that we can keep all the resources in the exact same state that they are currently in.
This approach allows us to manage our User Pool as code without disrupting the current user base and we can migrate that to AWS CDK as well.

### Steps to Import an Existing Cognito User Pool into CloudFormation:
**Export the Current User Pool Configuration:**
Use the AWS CLI to retrieve the configuration of your existing User Pool. This includes settings like policies, attributes, and triggers.
With the AWS CLI, you can use the following commands to describe your User Pool Resources:
```
aws cognito-idp describe-user-pool --user-pool-id YOUR_USER_POOL_ID
aws cognito-idp describe-user-pool-client  --user-pool-id $USER_POOL_ID --client-id $CLIENT_ID_TEST
aws cognito-idp describe-user-pool-domain --domain $DOMAIN_PREFIX
```

### Create a CloudFormation Template:   
Based on the exported configuration, draft a CloudFormation template that mirrors your existing User Pool’s settings.
Ensure all attributes, policies, and configurations match precisely.

Use the AWS CLI to validate the Cloudformation template:
```
aws cloudformation validate-template --template-body file://YOUR_CFN_TEMPLATE.yaml
```

**Prepare for Resource Import:**        
Before importing, ensure no changes are made to the User Pool during this process to maintain consistency.
Verify that all configurations in the template align with the current state of the User Pool.

**Execute the Import Process:**     
Use the AWS CLI to create a change set with the resources to import into CloudFormation:
```
aws cloudformation create-change-set \
        --stack-name YOUR_STACK_NAME \
        --change-set-name ImportChangeSet \
        --change-set-type IMPORT \
        --resources-to-import '[{"ResourceType":"AWS::Cognito::UserPool","LogicalResourceId":"MY_USER_POOL","ResourceIdentifier":{"UserPoolId":"YOUR_USER_POOL_ID"}}]' \
        --template-body file://template.yaml
```

Replace YOUR_STACK_NAME with your desired stack name.           
Replace MY_USER_POOL with the logical ID used in your template.         
Replace YOUR_USER_POOL_ID with your actual User Pool ID.            
Ensure template.yaml is the file name of your CloudFormation template.          

**Review and Execute the Change Set:**          
**After creating the change set, review it to confirm that it will import the User Pool as intended:**          
```
aws cloudformation describe-change-set --stack-name YOUR_STACK_NAME --change-set-name ImportChangeSet
```

**Once confirmed, execute the change set to perform the import:**                   
```
aws cloudformation execute-change-set --stack-name YOUR_STACK_NAME --change-set-name ImportChangeSet            
```

**If necessary, update the template (for instance to add missing tags:**
```
aws cloudformation update-stack \
    --stack-name test-cognito-stack \
    --template-body file://test-cognito-template.yaml \
    --tags Key=Application,Value="Distributie Portaal" Key=Stage,Value=NON-PROD Key=Squad,Value="Distributie Squad" \
    --capabilities CAPABILITY_IAM           
```

### Migrate to CDK

**Use the cfn template as source then execute this AWS CLI command:**           
```
cdk migrate --stack-name test-cognito-stack --language typescript --from-path ./test-cognito-template.yaml
```

**Incompatible properties in Cloudformation which are removed from the cfn template before the CDK Migration:**          
```yaml
SignInPolicy:
  AllowedFirstAuthFactors:
    - PASSWORD

AdvancedSecurityAdditionalFlows:   
  CustomAuthMode: ENFORCED

UserPoolTier: LITE
```

### Reference
**[CDK Migrate](https://aws.amazon.com/blogs/devops/announcing-cdk-migrate-a-single-command-to-migrate-to-the-aws-cdk/)**

