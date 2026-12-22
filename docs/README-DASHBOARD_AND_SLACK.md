# README #
## Cloudwatch Dashboard and Slack notifications
### Description ###

An AWS-CDK Project which creates a Cloudwatch dashboard, monitors and sends security findings from an AWS account to Slack. It contains a Basic Lambda function to create the Security Hub Custom Action. It has several Eventbridge Rules, SNS Topics, Deadletter Queues, and CloudWatch Alarms.

### Basic flow ###

![basic-flow](img/shn.png)

### Security: scan your project for vulnerabilities with Snyk
Check the Snyk readme here:

**[Snyk set-up](snyk-readme)**

## Useful commands

* `npm run build`   compile typescript to js
* `npm run watch`   watch for changes and compile
* `npm run test`    perform the jest unit tests
* `cdk deploy`      deploy this stack to your default AWS account/region
* `cdk diff`        compare deployed stack with current state
* `cdk synth`       emits the synthesized CloudFormation template
* `cdk doc`         opens the CDK API reference in your browser
* `cdk doctor`      checks your CDK project for potential problems
* `cdk context`     cached context values
* `cdk ls`          lists all stacks in the app
* `cdk destroy`     destroys the specified stack(s)
* `cdk metadata`    displays metadata about the specified stack
* `cdk init`        creates  a new CDK project in the current directory from a specified template

Options:
* `--verbose` show debug logs
* `--debug` additional debugging info


add this under scripts in package.json:
* `"check": "ncu \"/aws-cdk/\""`
* `"upgrade": "ncu -u \"/aws-cdk/\" && npm install"`

install this package:
* `npm install -g npm-check-updates`

then you can use these commands:
* `npm run check`           uses the npm-check-updates package to check for updates
* `npm run upgrade`         uses the npm-check-updates package to upgrade the packages
  after running upgrade the `package.json` file is up-to-date

### npm ci
Similar to npm install, `npm ci` it is used in automated environments such as test platforms, continuous integration, and deployment, any situation where you want to make sure you're doing a clean installation of your dependencies. It can be significantly faster than a regular `npm install` by skipping certain user-oriented features. It is also stricter than a regular install, 
which can help catch errors or inconsistencies caused by the incrementally-installed local environments of most npm users.

The main differences between `npm install` and `npm ci`:   
* The project must have an existing `package-lock.json`.
* If dependencies in the package lock do not match those in package.json, npm ci will exit with an error, instead of updating the package lock.
* `npm ci` can only install entire projects at a time, individual dependencies cannot be added with this command.

### CDK Pipelines
The CDK Pipelines application includes at least two stacks: one that represents the pipeline itself, and one or more stacks that represent the application deployed through it. 

### CodeStar Connection
A CodeStar connection allows AWS CodePipeline to access external resources, such as repositories in BitBucket.
Create a CodeStar connection using the AWS console. Ccpy the connection ARN and use it to create the source.

Example:
```
pipelines.CodePipelineSource.connection('owner/repo', 'main', {
connectionArn: 'arn:aws:codestar-connections:us-east-1:222222222222:connection/7d2469ff-514a-4e4f-9003-5ca4a43cdc41'
});
```


### Stages
Stacks can also be grouped into stages, which you can use to deploy copies of infrastructure stacks to different environments. For now, we'll consider the pipeline, and later delve into the application it will deploy.

### CodePipeline
The construct CodePipeline is the construct that represents a CDK Pipeline that uses AWS CodePipeline as its deployment engine. 
When you instantiate CodePipeline in a stack, you define the source location for the pipeline (e.g. a BitBucket repository) and the commands to build the app.

### CDK-Dia - Automated diagrams for CDK infrastructure
Cdk-dia diagrams your CDK provisioned infrastructure using the Grpahviz dot language.

####  Add cdk-dia to your CDK project
`$ npm install cdk-dia`

Usage: `npx cdk-dia` or `npx cdk-dia --stackname`

#### Install Graphviz Mac
`$ brew install graphviz`

#### Install Graphviz Windows
`winget install Graphviz.Graphviz`

## Diagrams

![cloudwatch-dashboard](diagrams/pipeline-diagram.png)

![cloudwatch-dashboard](diagrams/cloudwatch-dashboard-diagram.png)

![lambda](diagrams/lambda-diagram.png)


### Security Dashboard
**The following logic is applied:**

- all high and critical security findings are sent to Slack channel ```#oplage_prio_prod_probs```
- all medium findings are sent to Slack channel ```#oplage_prod_probs```

### Slack API Rate Limits ###
**[slack api rate-limits](https://api.slack.com/docs/rate-limits)**

### Example Slack Notification ###

![example](img/example.png)

### Securityhub supports two types of integration with EventBridge, both of which are supported by AWS Chatbot: ###

1. Standard Amazon CloudWatch events. Security Hub automatically sends all findings to EventBridge. Use this method to automatically send all Security Hub 
findings, or a filtered subset of findings, to an Amazon SNS topic to which AWS Chatbot subscribes.
2. Security Hub custom actions. Define custom actions in Security Hub and configure CloudWatch events rules to respond to those actions. The event rule uses 
   its Amazon SNS topic target to forward notifications to the SNS topic AWS Chatbot is subscribed to.

### Monitoring Dashboard in CloudWatch
Monitoring and alarms can be found in the CloudWatch Dashboard for this project. Alarm notifications will also be sent to our Slack channels.

### Troubleshooting AWS Chatbot - Most Common Problems

**Notifications aren't sent to chat rooms**
If you configured your AWS service to send notifications to the Amazon Simple Notification Service (Amazon SNS) topics mapped to AWS Chatbot, but the notifications aren't appearing in the chat rooms or channels, try the steps below.

If you have server-side encryption turned on for your Amazon SNS topics, they will not appear in your chat rooms. You can resolve this by turning off server-side encryption for your Amazon SNS topics. For information on how to disable server-side encryption for your Amazon SNS topics, see Enabling server-side encryption (SSE) for an Amazon SNS topic in the Amazon Simple Notification Service Developer Guide.

![don't do it](img/dont-do-it.png)
### So don't do this: ```KmsMasterKeyId: alias/aws/sns``` in your ```AWS::SNS::Topic``` ### 

**There is no connectivity**

Test your connectivity and your AWS Chatbot configuration by using the **Send test message** button in the AWS Chatbot console. For more information, see Test notifications from AWS services to Amazon Chime or Slack.


**The bot is not invited to the channel**

Ensure that the AWS Chatbot app ("@aws") is added to the Slack channel. If it hasn't, in Slack, add the AWS Chatbot app by choosing 'Add' apps from the 
channel's Details screen.  

**Configure ChatBot in Slack:**  

![chatbot](img/awschatbot-slack1.png)


**The notification's originating service is not supported by AWS Chatbot**

For a list of supported services, see Using AWS Chatbot with Other AWS Services.

**The SNS topic doesn't have a subscription to AWS Chatbot**

In the Amazon SNS console, go to the Topics page, choose the Subscriptions tab, and then verify that the topic has a subscription. If the topic doesn't, open the AWS Chatbot console, open your authorized client, and then look at the Configured channels or Configured webhooks list. Add a new channel or webhook configuration, and then add the SNS topic. Without this configuration, event notifications can't reach the chat rooms.

**Your SNS topic subscription to the AWS Chatbot has the 'Enable raw message delivery' setting enabled**

Don't enable the 'Enable raw message delivery' feature for any SNS topic subscriptions to AWS Chatbot.

**The event was throttled**

AWS Chatbot allows for 10 events per second. If more than 10 events per second are received, any event above 10 is throttled.

**[click here for chatbot-troubleshooting-guide](https://docs.aws.amazon.com/chatbot/latest/adminguide/chatbot-troubleshooting.html)**
