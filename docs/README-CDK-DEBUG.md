# Debug the AWS CDK CLI


**Clone AWS CDK from GitHub**

`git clone https://github.com/aws/aws-cdk.git`

**1. install tsc, tslint**

`npm install -g tsc`

`npm install -g tslint`

**2. pkglint, cdk-build-tools, awslint, cdkbuild (path, please adjust accordingly)**

`cd aws-cdk/tools/pkglint`

`npm run build`

`cd aws-cdk/tools/cdk-build-tools`

`PATH=$PATH:~/.ghq/github.com/aws/aws-cdk/tools/pkglint/bin`

`npm run build`

`cd ~/.ghq/github.com/aws/aws-cdk/tools/awslint`

`npm run build`

`cd aws-cdk/packages/aws-cdk`

`PATH=$PATH:~/.ghq/github.com/aws/aws-cdk/tools/cdk-build-tools/bin`

`PATH=$PATH:~/.ghq/github.com/aws/aws-cdk/tools/awslint/bin`

`npm run build`


**3. debugging a node application, please refer to the following:**

https://nodejs.org/api/debugger.html

`vi aws-cdk/packages/aws-cdk/bin/cdk.js`

**as a result, you will like this cdk.js**

```    
async function cliSynthesize(stackNames, exclusively) {
        debugger; charged with//debugger
        appStacks.processMetadata(stacks);
```

**4. perform any of CDK application in the CDK CLI you build**

`cd ${APPLICATION_DIR}/cdk`

`node inspect ~/.ghq/github.com/aws/aws-cdk/packages/aws-cdk/bin/cdk synth -v`
