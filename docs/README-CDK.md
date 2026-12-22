# AWS CDK:

**Make sure you have the AWS CLI `aws --version` and AWS CDK `cdk --version` installed and configured with the necessary credentials, see: `software.sh`**

**Check if the environment is already bootstrapped for the AWS CDK:**
```shell
printf "AWS CDK Bootstrap version = " && aws ssm get-parameters --name '/cdk-bootstrap/hnb659fds/version' --query 'Parameters[0].Value'
```

### Only use this for a new AWS account!

Run this script from your terminal, this only have to be done once, make sure you are logged into in to your AWS account `aws sts get-caller-identity --query Account --output text`

```shell
#!/bin/sh
# Bootstrap your AWS account
# Reference: https://docs.aws.amazon.com/cdk/v2/guide/bootstrapping.html
# CDK bootstrap creates a "CloudFormationExecutionRole" that CloudFormation assumes to deploy your stack.

# Bootstrap your AWS account for the AWS CDK and set the tags:
cdk bootstrap aws://YOUR_AWS_ACCOUNT_ID/eu-west-1 aws://YOUR_AWS_ACCOUNT_ID/us-east-1 \
  --tags Application=cdk-toolkit \
  --tags Stage=prod

# Check bootstrap version.
# printf "AWS CDK Bootstrap version = " && aws ssm get-parameters --name '/cdk-bootstrap/hnb659fds/version' --query 'Parameters[0].Value' 

Result:
✅  Environment aws://aws_account_id/us-east-1 bootstrapped.      
```

**Configure the Slack workspace client for DPG Media IT in the AWS console here: [Chat Clients](https://us-east-2.console.aws.amazon.com/chatbot/home?region=eu-west-1#/chat-clients). The Slackworkspace id = 'TE92U6HDY'.**        

- **Deploy the Parameter store stack: `cdk deploy RenovateParameterStoreStack`**      
- **Deploy the Chatbot stack: `cdk deploy RenovateAwsChatBotStack`**          

**Continue with SOPS here: [SOPS README.md](sops/README_SOPS.md)**                                 
**We use SOPS to deploy the secrets into Secrets Manager.**                              
- **When you finished SOPS deploy the Pipeline stack: `cdk deploy RenovatePipelineStack`**                               

---

> **Latest AWS CDK docs:**          
> For the latest CDK documentation, run `cdk docs`.

> **Pipeline:**   
> We assume you use a self-mutating pipeline, then if you add new application stages in the source code, or new stacks, the pipeline will automatically reconfigure itself to deploy those new stages and stacks.

> **Run the following commands to get the pipeline going:**             
> ```shell
> git commit -m "initial cdk codepipeline commit"
> git push
> cdk deploy PipelineStack
> ```

> **Important!**            
> Be sure to `git commit -m "initial cdk codepipeline commit"` and `git push` before deploying the Pipeline stack using `cdk deploy`!               
> The reason is that the pipeline will start deploying and self-mutating right away based on the sources in the repository, so the sources it finds in there should be the ones you want it to find.

> Before deploying new resources run `cdk diff` to check what will change in your environment if you deploy the stacks.

> **CDK deploy:**                               
> Before creating a change set, `cdk deploy` will compare the template and tags of the currently deployed stack to the template and tags that are about to be deployed and will skip deployment if they are identical.                  
> Use `cdk deploy --force` to override this behavior and always deploy the stack.

> **Tip:**                           
> If the pipeline fails before it reaches the **Update Pipeline Stage** you have to do a `cdk deploy` local. Then it will pick up the latest code changes again.

> **For development you can use this environment. Where the deployment will take place depends on the CLI's current credential settings:**
> ```typescript
> export const env = {
>    region: process.env.CDK_DEFAULT_REGION,
>    account: process.env.CDK_DEFAULT_ACCOUNT,
> };
> ```

> **Optional: test your Lambda Function locally with AWS SAM [Reference](https://docs.aws.amazon.com/serverless-application-model/latest/developerguide/serverless-sam-reference.html)**
> ```shell
> cdk synth --no-staging        
> sam local invoke MyFunction --no-event -t ./cdk.out/CdkSamExampleStack.template.json      
> ```
