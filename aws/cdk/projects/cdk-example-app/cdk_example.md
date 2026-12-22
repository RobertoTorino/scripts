# Deploy a Lambda and a S3 Bucket with the AWS CDK

### Prerequisites:
- Go
- Python
- Makefile

**If you run the script, it will install the latest AWS CDK version and set up a basic CDK project using Typescript.**   
**It needs all the files in the "demo" folder so leave them as is.**
**It contains 2 Lambda's and an AWS S3 Bucket**                 
**The purpose is to let you experience a basic IaC setup with the AWS CDK.**


## Development process via Makefile

To simplify the development process and provide an ability to run tests locally we use a Makefile. A developer can execute a series of actions or execute individual steps.

* Build and validate: `make`
* Execute integration tests: `make test`
* Validate new and changed stacks with the current state: `make compare`
* Cleanup the environment: `make clean`

Check the make file for more options.


### Instructions

**First run this script and let it finish.**
```shell 
1-cdk-app-example.sh
```

**Then inside the "cdk-app-example" folder run these commands:**

* `npx cdk synth -q`   emits the synthesized CloudFormation template, check the `cdk.out` folder for a template.json file.
* `tsc`  compile typescript to js, check for errors.
* `tsc --build --clean` clean up js.
* `aws sso login`  use your terminal to log in to your AWS account or use onelogin and this page: https://d-93677093a7.awsapps.com/start#/.
* `npx cdk deploy`  deploy this stack to your default AWS account.
* `aws s3 ls`  check for the 'my-cfd-demo-bucket' in your AWS account.
* `npx cdk destroy`  destroy the resources, wait for the process to finish.

Most likely you have to setup Python and initialize Go in this example project.

**Open the AWS console and look for the resources you just created.**

**Note: if you're missing NodeJs or the AWS-CLI in your environment you probably want to run `software.sh` first.**

---

**If you want to remove the demo go to the directory where you installed it and run: `rm -rvf cdk-app-example`. If you re-run the demo it will first remove the old one.**                  
**This is a very simple stack, in a real world scenario you would use a pipeline to deploy your resources.**

**As you can see in the diagram, CDK generated a custom resource, that is because we used the auto delete objects option for the s3 Bucket.**

![extended_diagram.png](images/extended_diagram.png)                                
           
