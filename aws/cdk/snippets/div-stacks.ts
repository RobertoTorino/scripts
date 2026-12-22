import {CfnOutput, Stack, StackProps} from 'aws-cdk-lib'
import {Construct} from 'constructs'
import {CloudFormationStackDriftDetectionCheck} from 'aws-cdk-lib/aws-config'
import {SnsTopic} from 'aws-cdk-lib/aws-events-targets'
import {Topic} from 'aws-cdk-lib/aws-sns'

export class DetectDriftStack extends Stack {
    constructor(scope: Construct, id: string, props: StackProps) {
        super(scope, id, props)

        const topic = new Topic(this, 'topic', {
            topicName: 'detect-drift-topic',
            displayName: 'detect-drift-topic'
        })

        const rule = new CloudFormationStackDriftDetectionCheck(this, 'drift-detection-check')
        rule.onComplianceChange('topic-event', {
            target: new SnsTopic(topic)
        })

        new CfnOutput(this, 'stack-output', {
            value: topic.topicArn,
            description: 'Arn of the topic to receive drifts detection notification'
        })
    }
}

// userData.addCommands('aws secretsmanager get-secret-value --secret-id "dev/testimage/mytestimage" | jq ".SecretString.Administrator" | net user Administrator')


// drift detection
const rule = new CloudFormationStackDriftDetectionCheck(this, 'drift-detection-check')
rule.onComplianceChange('topic-event', {
    target: new SnsTopic(Topic)
})

// how to make your own AWS CDK S3 secure bucket resource.

const bucket = new Bucket(this, 'my-bucket', {
enforceSSL: true,
encryption: s3.BucketEncryption.S3_MANAGED,
blockPublicAccess: s3.BlockPublicAccess.BLOCK_ALL,
})

// make your SecureBucket resource.

import * as s3 from 'aws-cdk-lib/aws-s3'
import {Construct} from 'constructs'
export class SecureBucket extends s3.Bucket {

   constructor (parent: Construct, id: string, props: s3.BucketProps) {

      const secureProps: s3.BucketProps = {
         ...props,
         enforceSSL: true,
         encryption: s3.BucketEncryption.S3_MANAGED,
         blockPublicAccess: s3.BlockPublicAccess.BLOCK_ALL,
      }
      super(parent, id, secureProps)
   }
}
// use the SecureBucket in a stack

import {Stack, StackProps} from 'aws-cdk-lib'
import {Construct} from 'constructs'
import {SecureBucket} from './secure-bucket'

export class CustomBucketsStack extends Stack {
   constructor(scope: Construct, id: string, props?: StackProps){
      super(scope, id, props);

      new SecureBucket(this, 'secure-bucket', {});
   }
}



// MongoDB has registered the resource with the name ‘MongoDB::Atlas::Cluster’ in the Cloudformation Registry.
// This resource can be used to provision a complete mongodb cluster in the MongoDB Atlas Cloud environment.

// prequisites
// You need to have an account at https://www.mongodb.com/atlas/database
// Next thing is to have a project in your mongo account
// Thirth you need to create an API Key. The api key consists of a public key and private key. When you generate this keep it on a safe place. we need it later.
// After the MongoDB setup, we need to do some actions in AWS.
//
// First we need to enable the resource.
// For this you need to go to https://console.aws.amazon.com/cloudformation/home in the us-east-1 region.
//
// Next goto Public Extentions and search in 3rd Party publishers for ‘MongoDB’.
// As a result you will find a lot of MongoDB resources. Select the ‘MongoDB::Atlas::Cluster’ Resource.
//
// In the dialog you will be asked for an Execution role ARN.
// We will create this new role in IAM. Keep the other values as default.

// create a new role with the following trusted entity policy :

// {
//     "Version": "2012-10-17",
//     "Statement": [
//         {
//             "Effect": "Allow",
//             "Principal": {
//                 "Service": "resources.cloudformation.amazonaws.com"
//             },
//             "Action": "sts:AssumeRole"
//         }
//     ]
// }

// add the ‘SecretsManagerReadWrite’ to the permissions. Give the Role a descriptive name.
// copy the ARN of the role and use this in the dialog on activating the ‘MongoDB::Atlas::Cluster’ resource.
// use the ‘‘MongoDB::Atlas::Cluster’ resource in our code.
// Next you will see a stack which provisions a ‘‘MongoDB::Atlas::Cluster’ resource.
// What you need to change for yourself is the public key, private key and the projectId. In this example a M10 Cluster is provisioned.

import { CfnResource, Stack, StackProps } from 'aws-cdk-lib';
import { Construct } from 'constructs';


export class MongoDbStack extends Stack {

  constructor(scope: Construct, id: string, props?: StackProps) {
    super(scope, id, props);

    const dbCluster = new CfnResource(this, 'cluster', {
      type: 'MongoDB::Atlas::Cluster',
      properties: {
          ApiKeys: {
            PublicKey: '{your-public-key-here}',
            PrivateKey: '{your-private-key-here}'
          },
          MongoDBMajorVersion: '5.0',
          ProjectId: '{your-atlas-mongodb-projectId-here}',
          Name: `${this.stackName}-cluster`, // change it to your needs.
          ProviderSettings: {
            ProviderName:'AWS',
            InstanceSizeName: 'M10',
            RegionName: 'eu-west-1',
          }
      }
    });
  }
}

// if you already have the pipeline deployed you will either have to destroy it and redeploy,
// or manually edit the buildspec of the CodeBuild project to get it to succeed the first time after making this change in the stack.
// else it will just keep failing at the Build step and never make it to the UpdatePipeline step to update the actual CodeBuild setting.

// pip install --trusted-host pypi.org --trusted-host pypi.python.org --trusted-host files.pythonhosted.org <package_name>

// Once and for all get rid of that annoying cdk error:
// Argument of type is not assignable to parameter of type Construct.
// The reason: non-identical versioning of packages.
// When working on a project all your packages must have the same version.
// Follow the steps in the package.json from C01 until C07 to clean up and reinstall your packages.
// It will move the caret in front of the packages and lock your version that way.
