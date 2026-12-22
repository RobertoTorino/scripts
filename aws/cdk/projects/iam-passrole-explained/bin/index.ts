#!/usr/bin/env node
import 'source-map-support/register';
import * as cdk from 'aws-cdk-lib';
import { PassRoleStack } from '../lib/iam-passrole-stack';

const app = new cdk.App();
new PassRoleStack(app, 'PassRoleStack', {
    env: {
        region: 'eu-west-1',
        account: 'aws-account-id',
    },
});
