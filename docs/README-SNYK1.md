## Install Snyk CLI

Install with npm
If you have Node.js installed locally, you can install snyk by running:

`npm install snyk@latest -g`

### Install with Homebrew (macOS, Linux)

Install Snyk CLI from Snyk tap with Homebrew by running:

`brew tap snyk/tap`  
`brew install snyk`

check version: `snyk --version`

Configure your environment to include the `SNYK_TOKEN` environment variable. You can find your API token on the dashboard after logging in.

Set the default snyk org in your environment: `snyk config set org=ORG_NAME`

Check the snyk config file: `snyk config`

You can use a `.snyk` config file in the root of your project dir to ignore findings or apply patches.
Docs here: [the-snyk-file](https://docs.snyk.io/features/fixing-and-prioritizing-issues/policies/the-.snyk-file)

### example ignore vulnerability:

```
ignore:
SNYK-CC-TF-124:
- '*':
reason: S3 bucket versioning disabled
expires: 2024-01-03T21:37:44.938Z
created: 2021-12-04T21:37:44.939Z
```

### Useful commands:
```
snyk auth  [authorize snyk]
snyk test  [run snyk]
snyk test --all-sub-projects --json [if your project contains subprojects and output in .json format]
snyk monitor [snapshot and continuously monitor your project, publishes findings to your dashboard]
snyk wizard [let Snyk create a .snyk config file]
```

### Snyk for your IDE

Snyk plugins are available in the marketplaces for Intellij and VS Code.  


### Snyk for your package.json

```
},
"scripts": {
"test": "snyk test && jest",
"snyk:test-all-sub": "snyk test --all-sub-projects",
"snyk:monitor-all-sub": "snyk monitor --all-sub-projects"
},
"devDependencies": {
"snyk": "^1.826.0"
}
```
### Snyk for your package.json to scan IaC
Scan the .json cloudformation template in the cdk.out folder, copy the .snyk ignore file to cdk.out, save results in snyk-iac-scan-reports.json file.

```
snyk test && cdk synth -q && cp -Rf .snyk cdk.out/.snyk && snyk iac test cdk.out --json-file-output=snyk-iac-scan-reports.json
```


### Snyk CI/CD integration buildspec

see buildspec file.

Possible exit codes in buildspec codes and their meaning:  
0: success: no vulnerabilities found.
1: action_needed: vulnerabilities found.
2: failure: try to re-run command.
3: failure: no supported projects detected. 

### Snyk is integrated in your AWS codepipeline
```
pipeline.addStage({
   stageName: 'SNYK_VULNERABILITY_SCAN',
   actions: [snykScanAction]
});
```

#### Flags

`snyk test || true` Use if you are interested in the report, but don't want to fail a CI build.

`--insecure` Ignore unknown certificate authorities if for instance zscaler is preventing snyk to perform the scan.

`--severity-threshold=low|medium|high|critical` Only report vulnerabilities of provided level or higher.

`--fail-on=all|upgradable|patchable` Only fail when there are vulnerabilities that can be fixed.
-  all: fails when there is at least one vulnerability that can be either upgraded or patched.
-  upgradable: fails when there is at least one vulnerability that can be upgraded.
-  patchable: fails when there is at least one vulnerability that can be patched.
   If vulnerabilities do not have a fix and this option is being used, tests will pass.
