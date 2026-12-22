

        const inline_pl_crowdstrike_s3: PolicyDocument = new iam.PolicyDocument({
            statements: [
                new iam.PolicyStatement({
                    actions: ['s3:ListBucket', 's3:GetObject'],
                    resources: ['arn:aws:s3:::cs-falcon-installers-repository-prod-034859948244-cf', 'arn:aws:s3:::cs-falcon-installers-repository-prod-034859948244-cf/*']
                }),
            ]
        })

        this.ec2_instance_role = new iam.Role(this, 'ec2 instance ssm role',{
            assumedBy: new iam.ServicePrincipal('ec2.amazonaws.com'),
            description: 'EC2 instance role for SSM',
            inlinePolicies: {
                decrypt_kms_ssm: inline_pl_decrpyt_kms,
                access_crowdstrik_s3: inline_pl_crowdstrike_s3
            },
            managedPolicies: [iam.ManagedPolicy.fromAwsManagedPolicyName('AmazonSSMManagedInstanceCore')]
        })

        Tags.of(this.ec2_instance_role).add('name', `ec2-instance-role-ssm`)

        const ec2_instance_profile = new iam.CfnInstanceProfile(this, 'ec2 instance profile ssm', {
            roles: [this.ec2_instance_role.roleName],
            instanceProfileName: 'ec2_instance_profile_ssm',
            path: '/',
        })

    }
}
