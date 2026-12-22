# Deploy an S3 Bucket with the AWS CDK in Go

**If you run the script, it will install the latest AWS CDK version and set up a basic CDK project using Go.**   
**It needs all the files in the "demo" folder so leave them as is.**
**It contains just one resource, an AWS s3 Bucket**                 
**The purpose is to let you experience a basic IaC setup with the AWS CDK in Go.**

### Instructions

**First run this script and let it finish.**      
```shell 
new-cdkgo-app.sh
```

**Then inside the "new-cdkgo-app" folder run these commands:**

* `go build` compiles the packages.
* `go install` compiles and installs the packages.
* `aws sso login`  use your terminal to log in to your AWS account or use onelogin and this page: https://d-93677093a7.awsapps.com/start#/.
* `cdk synth -q`   emits the synthesized CloudFormation template, check the `cdk.out` folder for a template.json file.
* `cdk deploy NewCdkgoAppStack`  deploy this stack to your default AWS account.     
* `aws s3 ls`  check for the 'MyNewCdkGoTestBucket' in your AWS account.       
* `cdk destroy NewCdkgoAppStack`  destroy the resources, wait for the process to finish.                


**If you want to remove the demo go to the directory where you installed it and run: `rm -rvf new-cdkgo-app`. If you re-run the demo it will first remove the old one.**                  
**This is a very simple stack, in a real world scenario you would use a pipeline to deploy your resources.**                        

**Note: if you're missing Go or the AWS-CLI in your environment you probably want to run `software.sh` first.**  

**If you encounter this error:** `unable to get caller identity, operation error STS: GetCallerIdentity, get identity: get credentials: failed to refresh cached credentials, the SSO session has expired or is invalid: failed to read cached SSO token file, open blablabla.json: no such file or directory.
exit status 1`                      
**you have to login into your AWS account first!**

---

**This is what your deployment policies will look like:**
![deployment.png](deployment.png)
