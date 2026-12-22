# The AWS Quiz (1)

#### Question one:
Our IT department is running a complex microservices architecture on AWS. We have multiple teams managing different microservices, each with unique access requirements. How can our IT department use AWS IAM (Identity and Access Management) to implement fine-grained access control for each team, ensuring they only have access to the resources they manage?
#### 3 points

1. Utilize IAM Roles with AWS Organizations
2. Implement IAM Policies with Resource-level Permissions
3. Leverage IAM Managed Policies for Teams
4. Apply IAM Policies with Tags for Microservices

#### Correct answer: Implement IAM Policies with Resource-level Permissions

#### Feedback for correct answers:
Yes, this is the correct answer!
Implementing IAM Policies with Resource-level Permissions allow specifying permissions for specific AWS resources. This approach enables fine-grained access control, ensuring each team has access only to the resources they manage.

#### Links for learning more about the subject:
* Identity-based policies and resource-based policies: https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies_identity-vs-resource.html
* AWS IAM: https://aws.amazon.com/iam/

#### Feedback for incorrect answers:
Unfortunately that is not the correct answer, the correct answer is: Implement IAM Policies with Resource-level Permissions.
Implementing IAM Policies with Resource-level Permissions allow specifying permissions for specific AWS resources. This approach enables fine-grained access control, ensuring each team has access only to the resources they manage.
Our advice is to learn more about AWS IAM policies. A good starting point is the official AWS documentation or the interactive AWS CloudQuest trainings program for starters.

#### Links for learning more about the subject:
* AWS IAM: https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies_identity-vs-resource.html and https://aws.amazon.com/iam/
* AWS Docs: https://docs.aws.amazon.com/
* AWS CloudQuest: https://aws.amazon.com/training/digital/aws-cloud-quest/


#### Question two:
One of our development teams has build a business critical application that requires low-latency access worldwide. They want to use AWS services to distribute the application content globally. Which AWS service or combination of services would you recommend for achieving low-latency access on a global scale?
#### 3 points

1. Amazon CloudFront with Multi-Region S3 Buckets
2. Amazon Route 53 with Multi-Region EC2 Instances
3. AWS Global Accelerator with Regional Lambda@Edge
4. Amazon S3 Transfer Acceleration with Regional CloudFront Distribution

#### Correct answer: AWS Global Accelerator with Regional Lambda@Edge

#### Feedback for correct answers
Yes, this is the correct answer!
AWS Global Accelerator, combined with Lambda@Edge functions deployed in multiple regions, allows us to achieve low-latency access worldwide by directing traffic to the optimal regional endpoint.

#### Links for learning more about the subject:
* AWS Global Accelarator docs: https://aws.amazon.com/global-accelerator/
* AWS Global Accelerator: https://youtube.com/watch?v=GAxrPQ3ycsQ
* AWS Lambda@edge: https://aws.amazon.com/lambda/edge/
* How to Set up a Lambda@Edge Function: https://youtube.com/watch?v=_LdGsvrD9gU

#### Feedback for incorrect answers:
Unfortunately that is not the correct answer, the correct answer is AWS Global Accelerator with Lambda@Edge.
AWS Global Accelerator, combined with Lambda@Edge functions deployed in multiple regions, allows us to achieve low-latency access worldwide by directing traffic to the optimal regional endpoint.
Our advice is to learn more about low latency solutions on AWS. A good starting point is the official AWS documentation or the interactive AWS CloudQuest trainings program for starters.

* AWS Global Accelarator docs: https://aws.amazon.com/global-accelerator/
* AWS Global Accelerator: https://youtube.com/watch?v=GAxrPQ3ycsQ
* AWS Docs: https://docs.aws.amazon.com/
* AWS Lambda@edge: https://aws.amazon.com/lambda/edge/
* How to Set up a Lambda@Edge Function: https://youtube.com/watch?v=_LdGsvrD9gU
* AWS CloudQuest: https://aws.amazon.com/training/digital/aws-cloud-quest/


#### Question three
Our development teams have a requirement to monitor and analyze logs from multiple AWS services in real-time. They need a centralized solution that supports custom log queries and provides insights into their infrastructure. Which AWS service should our teams use for this centralized logging and monitoring requirement?

1. AWS CloudTrail
2. Amazon CloudWatch Logs
3. AWS X-Ray
4. AWS Config


#### Question Four
Our Data team is developing a serverless application that requires a data store with low-latency access and a fully managed backend. They need a NoSQL database service that seamlessly scales based on demand. Which AWS service should the Data team choose for this serverless application's data store?

#### 3 points
1. Amazon RDS (Relational Database Service)
2. Amazon DynamoDB
3. Amazon Aurora
4. Amazon Redshift


#### Question Five
Our development team is concerned about the security of their API Gateway, which has to expose critical services to external partners. They want to implement authentication using an external identity provider (IdP) and ensure that only authorized users can access the APIs. Which authentication mechanism in API Gateway should the development team choose to meet these requirements?

#### 3 points
1. AWS Identity and Access Management (IAM) Authentication
2. Amazon Cognito User Pools
3. OAuth 2.0 Authorization Code Grant
4. AWS Lambda Authorizers


#### Question Six
Our development team needs to implement a serverless architecture for their application, leveraging AWS Lambda extensively. They need to handle asynchronous events, and it's crucial that these events are processed in a reliable and scalable manner. Which AWS service or feature should our development team use to achieve reliable event processing in a serverless architecture?

#### 3 points
1. AWS Step Functions
2. Amazon SQS (Simple Queue Service)
3. AWS Lambda Destinations
4. Amazon EventBridge


#### Question Seven
Which AWS service is designed to provide scalable and secure storage for static files, such as images, videos, and HTML files?

#### 1 points
1. Amazon RDS
2. Amazon S3
3. Amazon CloudWatch
4. AWS Lambda


#### Question Eight
Which AWS service is commonly used for deploying and managing containers in a scalable and reliable manner?

#### 1 point
1. Amazon ECS
2. AWS Lambda
3. Amazon SQS
4. Amazon SNS


#### Question Nine
Our Team is developing a set of RESTful APIs to expose our backend services securely to external consumers. We want to control access to the APIs, implement rate limiting, and monitor usage. Additionally, we aim to enforce SSL connections for all API requests. Which AWS service is best suited for achieving these requirements and should we recommend to the team?

#### 3 points
1. Amazon EC2
2. AWS Lambda
3. AWS API Gateway
4. Amazon CloudFront


#### Question Ten
Which AWS service can you use to set up a firewall at the network level to control inbound and outbound traffic to your EC2 instances?

#### 1 point
1. AWS WAF
2. Amazon VPC
3. AWS Shield
4. AWS IAM


#### Question Eleven
What is the purpose of AWS Trusted Advisor?

#### 1 point
1. To provide security best practices
2. To optimize costs and improve performance
3. To monitor real-time application logs
4. To automate infrastructure deployments


#### Question Twelve
Which AWS service can help you achieve compliance with data protection regulations by encrypting data at rest and in transit?

#### 1 point
1. AWS Key Management Service (KMS)
2. Amazon CloudFront
3. AWS Identity and Access Management (IAM)
4. AWS Config


#### Question Thirteen
We are hosting a website on AWS, and the business wants to ensure high availability and low-latency DNS resolution for their domain. The website is distributed across multiple AWS regions, and business needs a DNS service that can automatically route traffic to the nearest healthy endpoint. Which AWS service should we recommend to the business to achieve this goal?

#### 3 points
1. Amazon S3
2. Amazon EC2
3. AWS Route 53
4. AWS CloudFront


#### Question Fourteen
Our Team is planning to deploy a new microservices-based application. We want a serverless option for running containers without the need to manage the underlying infrastructure. Which AWS service is best suited for this requirement and should we recommend to the team?

#### 3 points
1. Amazon EC2
2. AWS Lambda
3. Amazon ECS (Elastic Container Service)
4. AWS Fargate


#### Question Fifteen
Our Team is developing a web application and we want to streamline the process of building, deploying, and hosting the application. We also want to implement continuous integration and continuous delivery (CI/CD) for our frontend. Which AWS service is best suited for this scenario and should we recommend to the team?

#### 3 points
1. Amazon S3
2. AWS Elastic Beanstalk
3. AWS Amplify
4. Amazon API Gateway
