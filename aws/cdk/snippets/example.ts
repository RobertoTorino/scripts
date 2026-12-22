import { Duration, RemovalPolicy, Stack, StackProps } from 'aws-cdk-lib';
import { ISlackChannelConfiguration, SlackChannelConfiguration } from 'aws-cdk-lib/aws-chatbot';
import {
    BuildEnvironmentVariableType, BuildSpec, Cache, ComputeType, IBuildImage, LinuxBuildImage, LocalCacheMode,
    PipelineProject, Project
} from 'aws-cdk-lib/aws-codebuild';
import { Artifact, Pipeline } from 'aws-cdk-lib/aws-codepipeline';
import {
    Action, CodeBuildAction, CodeBuildActionType, CodeStarConnectionsSourceAction, ManualApprovalAction
} from 'aws-cdk-lib/aws-codepipeline-actions';
import { Repository as EcrRepository } from 'aws-cdk-lib/aws-ecr';
import { AccountPrincipal, Effect, IRole, PolicyStatement, Role, ServicePrincipal } from 'aws-cdk-lib/aws-iam';
import { LogGroup, RetentionDays } from 'aws-cdk-lib/aws-logs';
import { BlockPublicAccess, Bucket, BucketEncryption } from 'aws-cdk-lib/aws-s3';
import { Construct } from 'constructs';

interface RepositoryStackProps extends StackProps {
    serviceName: string,
    branchName: string
}

const buildSpecLocation = (buildSpecName: string): string => {
    return `deployment/cdk/lib/buildspecs/${buildSpecName}`;
};

const uncheckedActionName = (stackComponentPrefix: string, actionPurpose: string): string => {
    return `${stackComponentPrefix}-${actionPurpose}-action`;
};

export const actionName = (stackComponentPrefix: string, actionPurpose: string): string => {
    let actionName = uncheckedActionName(stackComponentPrefix, actionPurpose);
    if (100 < actionName.length) {
        const numberOfCharactersToRemove = actionName.length - 100;
        actionName = uncheckedActionName(stackComponentPrefix.slice(0, stackComponentPrefix.length - numberOfCharactersToRemove), actionPurpose);
    }
    return actionName
};

export class TestPipelineStack extends Stack {

    constructor (scope: Construct, id: string, props: RepositoryStackProps) {
        super(scope, id, props);

        const artifactBucket = createBucket(this, props.serviceName, 'artifacts');
        const cacheBucket = createBucket(this, props.serviceName, 'cache');

        const codebuildLogGroup = new LogGroup(this, 'logGroup', {
            retention: RetentionDays.TWO_WEEKS,
            removalPolicy: RemovalPolicy.DESTROY,
            logGroupName: `/aws/codepipeline/${props.serviceName}`
        })

        const loggingPolicy = new PolicyStatement({
            effect: Effect.ALLOW,
            actions: [
                'logs:CreateLogStream',
                'logs:PutLogEvents'
            ],
            resources: [
                codebuildLogGroup.logGroupArn,
                `${codebuildLogGroup.logGroupArn}/*`
            ]
        })

        const codePipelineRole = new Role(this, 'codePipelineRole', {
            assumedBy: new ServicePrincipal('codepipeline.amazonaws.com')
        })

        const codeBuildDeployRole = new Role(this, 'codeBuildDeployRole', {
            assumedBy: new ServicePrincipal('codebuild.amazonaws.com')
        })
        codeBuildDeployRole.addToPolicy(loggingPolicy)

        codeBuildDeployRole.addToPolicy(new PolicyStatement({
            effect: Effect.ALLOW,
            actions: [
                'ecr:BatchGetImage',
                'ecr:PutImage',
                'ecs:RegisterTaskDefinition',
                'ecs:UpdateService',
                'ecs:TagResource',
                'ecs:DescribeServices',
                'ecs:DescribeTaskDefinition',
                'ecs:DescribeTasks',
                'ecs:ListTasks',
                'iam:PassRole'
            ],
            resources: [ '*' ]
        }));

        const pipeline = createPipeline(this, props.serviceName, artifactBucket, codePipelineRole);

        const corretto17Image = LinuxBuildImage.fromEcrRepository(EcrRepository.fromRepositoryName(this, 'corretto17Image',
                'oplage/amazon-corretto-17-build-image-ecr'),
            'latest');

        const pipelineSlackChannel = slackChannel(this);

        const sourceOutput = new Artifact();
        const sourceBuildArtifact = new Artifact('SourceBuiltZip');

        const sourceAction = createSourceAction(props.branchName, props.serviceName, sourceOutput, true, codePipelineRole);

        const codeBuildProjectRole = new Role(this, 'codeBuildProjectRole', {
            assumedBy: new ServicePrincipal('codebuild.amazonaws.com')
        })
        codeBuildProjectRole.addToPolicy(loggingPolicy)

        const codeBuildStageRole = new Role(this, 'codeBuildStageRole', {
            assumedBy: new AccountPrincipal(this.account)
        })

        const unitTestAction = createUnitTestAction(this, props.serviceName, props.serviceName, corretto17Image,
            props.branchName, cacheBucket, sourceOutput, pipelineSlackChannel,
            codebuildLogGroup, codeBuildProjectRole, codeBuildStageRole);

        const buildBootjarAction = createBuiltBootJarAction(this, props.serviceName, props.serviceName,
            props.branchName, corretto17Image, cacheBucket, sourceOutput, sourceBuildArtifact,
            pipelineSlackChannel, codebuildLogGroup, codeBuildProjectRole, codeBuildStageRole);

        const deployNonProdAction = createDeployNonProdAction(this, props.serviceName, corretto17Image,
            sourceBuildArtifact, 1, pipelineSlackChannel, codebuildLogGroup, codeBuildDeployRole, codeBuildStageRole);

        const vulnerabilityScanAction = createVulnerabilityAction(this, props.serviceName, corretto17Image,
            sourceBuildArtifact, 1, pipelineSlackChannel, codebuildLogGroup, codeBuildProjectRole, codeBuildStageRole);

        const manualApprovalAction = new ManualApprovalAction({
            actionName: `${props.serviceName.toString()}-manualApprovalDeployProdAction`,
            runOrder: 1,
            additionalInformation: `${props.serviceName.toString()} pipeline is waiting for manual approval before deploying to PROD`,
            notifyEmails: [],
        });

        const deployProdAction = createDeployProdAction(this, props.serviceName, corretto17Image,
            sourceBuildArtifact, pipelineSlackChannel, codebuildLogGroup, codeBuildDeployRole, codeBuildStageRole);

        addStage(pipeline, 'SOURCE', [ sourceAction ]);
        addStage(pipeline, 'BUILD', [ unitTestAction, buildBootjarAction ]);
        addStage(pipeline, 'DEPLOY_NON_PROD', [ deployNonProdAction ]);
        addStage(pipeline, 'TEST', [ vulnerabilityScanAction ]);
        addStage(pipeline, 'DEPLOY_PROD', [ manualApprovalAction, deployProdAction ]);

        pipeline.node.addDependency(codeBuildProjectRole);
        pipeline.node.addDependency(codeBuildStageRole);
    }
}

export class TestPipelineBranchStack extends Stack {

    constructor (scope: Construct, id: string, props: RepositoryStackProps) {
        super(scope, id, props);

        const stackComponentPrefix = `${props.stackName}`;

        const artifactBucket = createBucket(this, stackComponentPrefix, 'artifacts');
        const cacheBucket = createBucket(this, stackComponentPrefix, 'cache');

        const codebuildLogGroup = new LogGroup(this, 'logGroup', {
            retention: RetentionDays.TWO_WEEKS,
            removalPolicy: RemovalPolicy.DESTROY,
            logGroupName: `/aws/codepipeline/${props.stackName}`
        })

        const codePipelineRole = new Role(this, 'codePipelineRole', {
            assumedBy: new ServicePrincipal('codepipeline.amazonaws.com')
        })

        const pipeline = createPipeline(this, stackComponentPrefix, artifactBucket, codePipelineRole);

        const corretto17Image = LinuxBuildImage.fromEcrRepository(EcrRepository.fromRepositoryName(this, 'corretto17Image',
                'oplage/amzn-c17-build-image-ecr'),
            'latest');

        const pipelineSlackChannel = undefined;

        const sourceOutput = new Artifact();
        const sourceBuildArtifact = new Artifact('SourceBuiltZip');

        const sourceAction = createSourceAction(props.branchName, props.serviceName, sourceOutput, true, codePipelineRole);

        const loggingPolicy = new PolicyStatement({
            effect: Effect.ALLOW,
            actions: [
                'logs:CreateLogStream',
                'logs:PutLogEvents'
            ],
            resources: [
                codebuildLogGroup.logGroupArn,
                `${codebuildLogGroup.logGroupArn}/*`
            ]
        })

        const codeBuildProjectRole = new Role(this, 'codebuildProjectRole', {
            assumedBy: new ServicePrincipal('codebuild.amazonaws.com')
        })
        codeBuildProjectRole.addToPolicy(loggingPolicy)

        const codeBuildDeployRole = new Role(this, 'deployProjectRole', {
            assumedBy: new ServicePrincipal('codebuild.amazonaws.com')
        })

        codeBuildDeployRole.addToPolicy(new PolicyStatement({
            effect: Effect.ALLOW,
            actions: [
                'ecr:BatchGetImage',
                'ecr:PutImage',
                'ecs:RegisterTaskDefinition',
                'ecs:UpdateService',
                'ecs:TagResource',
                'ecs:DescribeServices',
                'ecs:DescribeTaskDefinition',
                'ecs:DescribeTasks',
                'ecs:ListTasks',
                'iam:PassRole'
            ],
            resources: [ '*' ]
        }));

        codeBuildDeployRole.addToPolicy(loggingPolicy)

        const codeBuildStageRole = new Role(this, 'codeBuildStageRole', {
            assumedBy: new AccountPrincipal(this.account)
        })
        codeBuildStageRole.addToPolicy(loggingPolicy)


        const unitTestAction = createUnitTestAction(this, stackComponentPrefix, props.serviceName, corretto17Image,
            props.branchName, cacheBucket, sourceOutput, pipelineSlackChannel, codebuildLogGroup,
            codeBuildProjectRole, codeBuildStageRole);

        const buildBootjarAction = createBuiltBootJarAction(this, stackComponentPrefix, props.serviceName,
            props.branchName, corretto17Image, cacheBucket, sourceOutput, sourceBuildArtifact,
            pipelineSlackChannel, codebuildLogGroup, codeBuildProjectRole, codeBuildStageRole);

        const teamEmailAddresses = teamEmailAddress(this);

        const manualApprovalAction = new ManualApprovalAction({
            actionName: `${props.serviceName.toString()}-manualApprovalDeployProdAction`,
            runOrder: 1,
            additionalInformation: `${props.serviceName.toString()} pipeline is waiting for manual approval before deploying to PROD`,
            notifyEmails: teamEmailAddresses
        });

        const deployNonProdAction = createDeployNonProdAction(this, stackComponentPrefix, corretto17Image,
            sourceBuildArtifact, 2, pipelineSlackChannel, codebuildLogGroup, codeBuildDeployRole, codeBuildStageRole);

        const vulnerabilityScanAction = createVulnerabilityAction(this, stackComponentPrefix, corretto17Image,
            sourceBuildArtifact, 2, pipelineSlackChannel, codebuildLogGroup, codeBuildProjectRole, codeBuildStageRole);

        addStage(pipeline, 'SOURCE', [ sourceAction ]);
        addStage(pipeline, 'BUILD', [ unitTestAction, buildBootjarAction ]);
        addStage(pipeline, 'DEPLOY_NON_PROD', [ manualApprovalAction, deployNonProdAction ]);
        addStage(pipeline, 'TEST', [ vulnerabilityScanAction ]);
    }
}

const createBucket = (scope: Construct, stackComponentPrefix: string, bucketPurpose: string) => {
    const maxBucketNameLength = 63;
    let bucketName = `${stackComponentPrefix}-pipeline-${bucketPurpose}`;
    if (bucketName.length > maxBucketNameLength) {
        const numberOfCharactersToRemove = bucketName.length - maxBucketNameLength;
        bucketName = `${stackComponentPrefix.slice(0, stackComponentPrefix.length - numberOfCharactersToRemove)}-pipeline-${bucketPurpose}`;
    }
    return new Bucket(scope, `${stackComponentPrefix}-${bucketPurpose}-bucket`, {
        lifecycleRules: [ {
            expiration: Duration.days(1),
            enabled: true,
        } ],
        versioned: true,
        bucketName: bucketName,
        blockPublicAccess: BlockPublicAccess.BLOCK_ALL,
        removalPolicy: RemovalPolicy.DESTROY,
        autoDeleteObjects: true,
        enforceSSL: true,
        encryption: BucketEncryption.S3_MANAGED
    });
}

const addStage = (pipeline: Pipeline, stageName: string, actions: Action[]) => {
    pipeline.addStage({
        stageName: stageName,
        actions: actions
    });
};

const slackChannel = (scope: Construct) => {
    return SlackChannelConfiguration.fromSlackChannelConfigurationArn(scope,
        'pipelineSlackChannel',
        'arn:aws:chatbot::978605098368:chat-configuration/slack-channel/oplage-builds');
};

const addNotification = (project: Project, pipelineSlackChannel: ISlackChannelConfiguration | undefined) => {
    if (pipelineSlackChannel !== undefined) {
        const id = `NotifyOnBuildFailed-${project.node.addr}`;
        project.notifyOnBuildFailed(id, pipelineSlackChannel);
    }
};

const createPipeline = function (scope: Construct, stackComponentPrefix: string, artifactBucket: Bucket, pipelineRole: IRole): Pipeline {
    return new Pipeline(scope, 'pipeline', {
        pipelineName: `${stackComponentPrefix}-pipeline`,
        artifactBucket: artifactBucket,
        role: pipelineRole
    });
};

const createSourceAction = function (branch: string, repo: string, sourceOutput: Artifact,
                                     triggerOnPush: boolean, projectRole: IRole): CodeStarConnectionsSourceAction {
    return new CodeStarConnectionsSourceAction({
        actionName: 'BitbucketSource',
        branch: branch,
        connectionArn: 'arn:aws:codestar-connections:eu-west-1:978605098368:connection/1b495c0c-9bc5-4463-a796-0653b2769015',
        owner: 'persgroep',
        repo: repo,
        runOrder: 1,
        output: sourceOutput,
        variablesNamespace: 'SourceVariables',
        triggerOnPush: triggerOnPush,
        role: projectRole
    });
}

const createUnitTestAction = function (scope: Construct, stackComponentPrefix: string, repoName: string, buildImage: IBuildImage,
                                       branchName: string, cacheBucket: Bucket,
                                       sourceOutput: Artifact, pipelineSlackChannel: ISlackChannelConfiguration | undefined,
                                       logGroup: LogGroup, projectRole: IRole, actionRole: IRole): CodeBuildAction {
    const unitTestProject = new PipelineProject(scope, 'unitTestProject', {
        projectName: `${stackComponentPrefix}-unitTestProject`,
        description: `runs the unittests for ${stackComponentPrefix} branch ${branchName}`,
        environment: {
            computeType: ComputeType.LARGE,
            buildImage: buildImage,
            privileged: true,
            environmentVariables: {
                'REPO_NAME': {
                    type: BuildEnvironmentVariableType.PLAINTEXT,
                    value: repoName
                },
                'ARTIFACTORY_USERNAME': {
                    type: BuildEnvironmentVariableType.SECRETS_MANAGER,
                    value: '/artifactory:user'
                },
                'ARTIFACTORY_PASSWORD': {
                    type: BuildEnvironmentVariableType.SECRETS_MANAGER,
                    value: '/artifactory:password'
                }
            }
        },
        buildSpec: BuildSpec.fromSourceFilename(buildSpecLocation('buildspec-unittest.yml')),
        timeout: Duration.minutes(10),
        cache: Cache.bucket(cacheBucket, { prefix: 'build-cache-unittest' }),
        logging: {
            cloudWatch: {
                logGroup: logGroup,
                enabled: true
            }
        },
        role: projectRole
    });
    addNotification(unitTestProject, pipelineSlackChannel);

    return new CodeBuildAction({
        actionName: actionName(stackComponentPrefix, 'unitTest'),
        project: unitTestProject,
        input: sourceOutput,
        runOrder: 1,
        role: actionRole
    });
};

const createBuiltBootJarAction = function (scope: Construct, stackComponentPrefix: string, repoName: string,
                                           branchName: string, buildImage: IBuildImage,
                                           cacheBucket: Bucket, sourceOutput: Artifact,
                                           sourceBuildArtifact: Artifact,
                                           pipelineSlackChannel: ISlackChannelConfiguration | undefined,
                                           logGroup: LogGroup, projectRole: IRole, actionRole: IRole): CodeBuildAction {
    const buildBootjarProject = new PipelineProject(scope, 'buildBootjarProject', {
        projectName: `${stackComponentPrefix}-buildBootjarProject`,
        description: `runs integrationTest, builds the bootJar & runs codeCoverageReport for ${stackComponentPrefix} branch ${branchName}`,
        environment: {
            computeType: ComputeType.LARGE,
            buildImage: buildImage,
            privileged: true,
            environmentVariables: {
                'REPO_NAME': {
                    type: BuildEnvironmentVariableType.PLAINTEXT,
                    value: repoName
                },
                'SONAR_TOKEN': { type: BuildEnvironmentVariableType.SECRETS_MANAGER, value: '/sonar:token' },
                'ARTIFACTORY_USERNAME': {
                    type: BuildEnvironmentVariableType.SECRETS_MANAGER,
                    value: '/artifactory:user'
                },
                'ARTIFACTORY_PASSWORD': {
                    type: BuildEnvironmentVariableType.SECRETS_MANAGER,
                    value: '/artifactory:password'
                },
                'BRANCH_NAME': {
                    type: BuildEnvironmentVariableType.PLAINTEXT,
                    value: branchName
                }
            }
        },
        buildSpec: BuildSpec.fromSourceFilename(buildSpecLocation('buildspec-buildBootjar.yml')),
        timeout: Duration.minutes(15),
        cache: Cache.bucket(cacheBucket, { prefix: 'build-cache-bootjar' }),
        logging: {
            cloudWatch: {
                enabled: true,
                logGroup: logGroup
            }
        },
        role: projectRole
    });
    buildBootjarProject.addToRolePolicy(new PolicyStatement({
        effect: Effect.ALLOW,
        actions: [ 'secretsmanager:GetSecretValue' ],
        resources: [ '*' ]
    }));

    addNotification(buildBootjarProject, pipelineSlackChannel);

    return new CodeBuildAction({
        actionName: actionName(stackComponentPrefix, 'buildBootjar'),
        project: buildBootjarProject,
        input: sourceOutput,
        outputs: [ sourceBuildArtifact ],
        runOrder: 1,
        role: actionRole
    });
};

const createDeployNonProdAction = function (scope: Construct, stackComponentPrefix: string, buildImage: IBuildImage,
                                            sourceBuildArtifact: Artifact,
                                            runOrder: number, pipelineSlackChannel: ISlackChannelConfiguration | undefined,
                                            logGroup: LogGroup, projectRole: IRole, actionRole: IRole): CodeBuildAction {
    const deployNonProdProject = new PipelineProject(scope, 'deployNonProdProject', {
        projectName: `${stackComponentPrefix}-deployNonProdProject`,
        description: 'Builds docker image, pushes to ECR and deploys to non-prod',
        environment: {
            computeType: ComputeType.SMALL,
            buildImage: buildImage,
            privileged: true,
            environmentVariables: {
                'POSTMAN_API_KEY_NON_PROD': {
                    type: BuildEnvironmentVariableType.SECRETS_MANAGER,
                    value: '/apikeys/non-prod:postman-api-key'
                }
            }
        },
        buildSpec: BuildSpec.fromSourceFilename(buildSpecLocation('buildspec-deployNonProd.yml')),
        timeout: Duration.minutes(10),
        cache: Cache.local(LocalCacheMode.DOCKER_LAYER),
        logging: {
            cloudWatch: {
                enabled: true,
                logGroup: logGroup
            }
        },
        role: projectRole
    });

    deployNonProdProject.addToRolePolicy(new PolicyStatement({
        effect: Effect.ALLOW,
        actions: [ 'ecr:InitiateLayerUpload', 'ecr:UploadLayerPart', 'ecr:CompleteLayerUpload',
            'ecr:BatchCheckLayerAvailability', 'ecr:PutImage', 'ecs:RegisterTaskDefinition',
            'secretsmanager:GetSecretValue', 'iam:PassRole', 'ecs:UpdateService', 'ecs:TagResource',
            'ecs:DescribeServices', 'ecs:DescribeTaskDefinition', 'ecs:DescribeTasks', 'ecs:ListTasks' ],
        resources: [ '*' ]
    }));

    addNotification(deployNonProdProject, pipelineSlackChannel);

    return new CodeBuildAction({
        actionName: actionName(stackComponentPrefix, 'deployNonProd'),
        project: deployNonProdProject,
        input: sourceBuildArtifact,
        runOrder: runOrder,
        role: actionRole
    });
}

const createVulnerabilityAction = function (scope: Construct, stackComponentPrefix: string, buildImage: IBuildImage,
                                            sourceBuildArtifact: Artifact,
                                            runOrder: number, pipelineSlackChannel: ISlackChannelConfiguration | undefined,
                                            logGroup: LogGroup, projectRole: IRole, actionRole: IRole): CodeBuildAction {
    const vulnerabilityScanProject = new PipelineProject(scope, 'vulnerabilityScanProject', {
        projectName: `${stackComponentPrefix}-vulnerabilityScanProject`,
        description: 'Scans the ecr image for vulnerabilities',
        environment: {
            computeType: ComputeType.SMALL,
            buildImage: buildImage,
            privileged: true
        },
        buildSpec: BuildSpec.fromSourceFilename(buildSpecLocation('buildspec-vulnerabilityScan.yml')),
        timeout: Duration.minutes(5),
        logging: {
            cloudWatch: {
                enabled: true,
                logGroup: logGroup
            }
        },
        role: projectRole
    });

    vulnerabilityScanProject.addToRolePolicy(new PolicyStatement({
        effect: Effect.ALLOW,
        actions: [
            'ecr:DescribeImages',
            'ecr:DescribeImagesFindings',
            'ecr:DescribeImageScanFindings',
            'iam:PassRole' ],
        resources: [ '*' ]
    }));

    addNotification(vulnerabilityScanProject, pipelineSlackChannel);

    return new CodeBuildAction({
        actionName: actionName(stackComponentPrefix, 'vulnerabilityScan'),
        project: vulnerabilityScanProject,
        input: sourceBuildArtifact,
        type: CodeBuildActionType.TEST,
        runOrder: runOrder,
        role: actionRole
    });
};

const createDeployProdAction = function (scope: Construct, stackComponentPrefix: string, buildImage: IBuildImage,
                                         sourceBuildArtifact: Artifact,
                                         pipelineSlackChannel: ISlackChannelConfiguration | undefined,
                                         logGroup: LogGroup, projectRole: IRole, actionRole: IRole): CodeBuildAction {
    const deployProdProject = new PipelineProject(scope, 'deployProdProject', {
        projectName: `${stackComponentPrefix}-deployProdProject`,
        description: 'deploys to prod',
        environment: {
            computeType: ComputeType.SMALL,
            buildImage: buildImage,
            privileged: true,
            environmentVariables: {
                'CONFIG_SERVER_PWD': {
                    type: BuildEnvironmentVariableType.SECRETS_MANAGER,
                    value: 'csa/configserver:password'
                },
                'POSTMAN_API_KEY_PROD': {
                    type: BuildEnvironmentVariableType.SECRETS_MANAGER,
                    value: '/apikeys/prod:postman-api-key'
                }
            }
        },
        buildSpec: BuildSpec.fromSourceFilename(buildSpecLocation('buildspec-deployProd.yml')),
        timeout: Duration.minutes(10),
        queuedTimeout: Duration.minutes(30),
        logging: {
            cloudWatch: {
                enabled: true,
                logGroup: logGroup
            }
        },
        role: projectRole
    });

    addNotification(deployProdProject, pipelineSlackChannel);

    return new CodeBuildAction({
        actionName: actionName(stackComponentPrefix, 'deployProd'),
        project: deployProdProject,
        input: sourceBuildArtifact,
        runOrder: 2,
        role: actionRole
    });
}
