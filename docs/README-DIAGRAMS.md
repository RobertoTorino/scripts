## cfn-diagram: CLI tool to visualise CloudFormation/SAM/CDK templates as diagrams

**[cfn-diagram](https://github.com/mhlabs/cfn-diagram)**

### Installation
```typescript
npm i -g @mhlabs/cfn-diagram
```


### Usage

`|Usage: |cfn-dia|[options] |[command]|`

**examples**    
```typescript
cfn-dia draw.io d, --template-file subscription-service-repository.template.json     
cfn-dia html h, --template-file subscription-service-repository.template.json      
cfn-dia ascii-art a, --template-file subscription-service-repository.template.json
```


| Options:   | Description                |
|------------|----------------------------|
| -v, --vers | Output the current version |
| -h, --help | Display help for command   |

| Commands:      | Description                                                |
|----------------|------------------------------------------------------------|
| draw.io d      | Generates a draw.io diagram from a CloudFormation template |
| html h         | [options]                                                  |
| browse b       | [options]                                                  | 
| help [command] | Display help for command                                   |

| Draw.io Options:                   | Description                                          |
|------------------------------------|------------------------------------------------------|
| -t, --template-file [templateFile] | Path to template or cdk.json file                    |
| -c, --ci-mode                      | Disable terminal/console interactivity               |
| -o, --output-file [outputFile]     | Name of output file                                  |
| -co, --cdk-output [outputPath]     | CDK synth output path                                |
| -s, --skip-synth                   | Skips CDK synth                                      |
| -e, --exclude-types [excludeTypes] | List of resource types to exclude when using CI mode |

`Usage: cfn-dia html|h [options]`

#### Generates a vis.js diagram from a CloudFormation template

| Html Options:                      | Description                                                              |
|------------------------------------|--------------------------------------------------------------------------|
| -t, --template-file [templateFile] | Path to template or cdk.json file (default: "template.yaml or cdk.json") |
| --stacks [stacks]                  | Comma separated list of stack name(s) to include Defaults to all         |
| -c, --ci-mode                      | Disable terminal/console interactivity                                   |   
|                                    |                                                                          |
| -o, --output-path [outputPath]     | Name of output file                                                      |
| -co, --cdk-output [outputPath]     | CDK synth output path                                                    |
| -s, --skip-synth                   | Skips CDK synth                                                          |

Example
`cfn-dia html -t template.yaml`

For CDK stacks, go to project directory (where cdk.json is located) and enter
`cfn-dia html`

Large stacks, in particular multi-stack CDK projects, generate huge diagrams.      
You can pass the stack names you want to render using the --stacks argument followed by a comma separated list of stack names.

Usage: cfn-dia ascii-art|a [options]

### Generates an ascii-art diagram from a CloudFormation template

| Html Options:                         | Description                                                                   |
|---------------------------------------|-------------------------------------------------------------------------------|
| -t, --template-file [templateFile]    | Path to template or cdk.json file (default: "template.yaml or cdk.json")      |
| --stacks [stacks]                     | Comma separated list of stack name(s) to include. Defaults to all.            |
| -co, --cdk-output [outputPath]        | CDK synth output path (default: "cdk.out")                                    |
| -s, --skip-synth                      | Skips CDK synth (default: false)                                              |
| -w, --watch                           | Watch for changes in template and rerender diagram on change (default: false) |
| -e, --exclude-types [excludeTypes...] | List of resource types to exclude when using CI mode                          |
| -h, --help                            | display help for command                                                      |

CI-mode This functionality lives in its own CLI, cfn-diagram-ci.     
This is because it requires headless Chromium to be installed, which makes the package size very large.

It uses pageres to generate a screenshot of a HTML diagram.        
This can be used in a CI/CD pipeline to keep an always up-to-date diagram in your readme-file.

Installation npm install -g @mhlabs/cfn-diagram-ci Example:
cfn-dia-ci html -t --template-file subscription-service-repository.template.json

-------


## CDK-Dia - Automated diagrams for CDK infrastructure

**[cdk-dia](https://github.com/pistazie/cdk-dia)**

Cdk-dia diagrams your CDK provisioned infrastructure using the Grpahviz dot lanuguage.

#### Add cdk-dia to your CDK project

```typescript
npm install cdk-dia
```
npm install cdk-dia

#### Install Graphviz

`brew install graphviz`

- If you don't use brew: Graphviz installation in many environments is well documented.

#### Windows Package Manager provides Graphviz Windows packages.

`winget install Graphviz.Graphviz`

- make sure Graphviz's dot binary is available in your PATH. For Windows:

`C:\Program Files\Graphviz\bin`


#### Synthesize your CDK application

```typescript
cdk synth
```


#### Generate a CDK-DIA diagram

```typescript
npx cdk-dia --help                               // Get possible arguments
npx cdk-dia                                      // diagram from available stack(s)
npx cdk-dia --stacks {stack-name}                // only diagram chosen aws-cdk stacks
npx cdk-dia --stacks pipelinestack/prod/database // choose stacks by path (nested stacks, pipeline stacks)
```




