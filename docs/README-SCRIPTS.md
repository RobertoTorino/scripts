# Sample Scripts

**[AWS CLI Filters](https://docs.aws.amazon.com/cli/latest/userguide/cli-usage-filter.html)**

#### Check Crowdstrike (Windows)
```shell
#!/bin/sh

sc.exe query csagent
```

#### Find Untagged Resources
```shell
#!/bin/sh

TAGS=$(aws configservice describe-config-rules \
--config-rule-names \
--query 'ConfigRules[?ConfigRuleName!=`null`]|[?contains(ConfigRuleName, `beta-tagging`) == `true`].[ConfigRuleName]' --output text)

aws configservice get-compliance-details-by-config-rule --no-cli-pager \
--config-rule-name $TAGS \
--query 'EvaluationResults[*].{ComplianceType:ComplianceType,resourceType:EvaluationResultIdentifier.EvaluationResultQualifier.ResourceType,ResourceId:EvaluationResultIdentifier.EvaluationResultQualifier.ResourceId,ResultRecordedTime:ResultRecordedTime,Annotation:Annotation}' \
--compliance-types NON_COMPLIANT \
--output json > tag-details.json
```

#### Set Tags
```shell
# tags on volume
aws ec2 create-tags --resources vol-0a8121e14e6af8e6d \
--tags Key=Application,Value=appName Key=Stage,Value=prod

# tags on secretsmanager
aws secretsmanager tag-resource \
--secret-id poc/windows/backup \
--tags '[{"Key": "Application", "Value": "appName"}, {"Key": "Stage", "Value": "prod"}]'
```

#### Find ConfigRules Test
```shell
#!/bin/sh

# https://docs.commonfate.io/granted/getting-started
alias assume="source assume"

PROFILE="PROFILE-NAME"

assume $PROFILE

aws configservice describe-config-rules \
--config-rule-names \
--query 'ConfigRules[?ConfigRuleName!=`null`]|[?contains(ConfigRuleName, `-rapid7-`) == `true`].[ConfigRules,ConfigRuleName]' --output json > RAPID7_DETAILS.json

CONFIG_RULE=`awk -F'\t' 'NR>2 && $1 ~ /edr/ {gsub(/[[:space:]]+/, ""); gsub(/[^[:alnum:]]/, ""); print $0 }' RAPID7_DETAILS.json > new.json`

FILES=`find . -type f -print | wc -l`
echo "There are $FILES files in the current working directory."
```

#### JQ Example
```shell
jq '.data.inventory.list.content[] | select(.owner.id == "67890").item.name'
```

#### Find value: "navigate" to where you want to make the query. `.data.inventory.list.content`.
```json
[
  {
    "item": {
      "name": "minivan"
    },
    "owner": {
      "id": "12345",
      "state": "CA"
    }
  },
  {
    "item": {
      "name": "sedan"
    },
    "owner": {
      "id": "67890",
      "state": "AZ"
    }
  }
]
```

#### Iterate over that array's items, which gives us a stream of objects, `.[]`.
```json
{
  "item": {
    "name": "minivan"
  },
  "owner": {
    "id": "12345",
    "state": "CA"
  }
}
```
```json
{
  "item": {
    "name": "sedan"
  },
  "owner": {
    "id": "67890",
    "state": "AZ"
  }
}
```

#### From these objects we select those that match your criteria, `select(.owner.id == "67890")`.
```json
{
  "item": {
    "name": "sedan"
  },
  "owner": {
    "id": "67890",
    "state": "AZ"
  }
}
```
#### Finally, we extract the value you're interested in, `.item.name "sedan"`. Everything combined in a jq call would be:
```shell
jq '.data.inventory.list.content[] | select(.owner.id == "67890").item.name' "sedan"
```
#### This _output is still valid JSON document (containing nothing but a JSON string). If you want to process the output as raw text, use the `--raw` or `-r` option:
```shell
jq -r '.data.inventory.list.content[] | select(.owner.id == "67890").item.name' "sedan"
```

#### Make sure the script is always executed independent of the DIR where it is located
```shell
#!/bin/cli-help

SOURCE="${BASH_SOURCE[0]}"

while [ -h "$SOURCE" ]; do
  # resolve $SOURCE until the file is no longer a symlink
  TARGET="$(readlink "$SOURCE")"
  if [[ $TARGET == /* ]]; then
    echo "Source file: '$SOURCE' is an absolute symlink to: '$TARGET'"
    SOURCE="$TARGET"
  else
    DIR="$( dirname "$SOURCE" )"
    echo "Source file: '$SOURCE' is a relative symlink to: '$TARGET' (relative to dir: '$DIR')"
  fi
    SOURCE="$DIR/$TARGET"
    # if $SOURCE was a relative symlink, we need to resolve it relative to the path where the symlink file was located
done

echo "Source file: '$SOURCE'"
RDIR="$( dirname "$SOURCE" )"
DIR="$( cd -P "$( dirname "$SOURCE" )" >/dev/null 2>&1 && pwd )"
if [ "$DIR" != "$RDIR" ]; then
  echo "Source dir: '$RDIR' Resolves to source dir: '$DIR'"
fi

echo "Current working dir: '$DIR'"
echo " "

echo "Now wait 3 seconds for script to be terminated"
#sleep 3
#kill -9 $PPID
```

#### Set Autoscaling Group To Zero
```shell
#!/bin/sh
# For aws cli debug use: aws "command" --debug.

alias assume="source assume"
PROFILE="SANDBOX-ADMIN CENTRAL-ADMIN OPLAGE-ADMIN LVK-PROD-ADMIN CENTRAL-288936206047 OPLAGE-978605098368 TELEPHONY-284669853159 CSS-PROD-037525244008 CSS-NONPROD-009919116310
CSS-BUILD-144590576402 DISTRIBUTIE-769369456184 PARADISE-PROD-691915824634 PARADISE-NONPROD-715510619576 IDE-PROD-179998496726
IDE-NONPROD-251435566196 IDE-BUILD-277447108860 LVK-PROD-314842100699 LVK-NONPROD-801408737207 LVK-BUILD-035288788583
MONITORING-PROD-912801296442 MONITORING-NONPROD-962625847340"

select profile in $PROFILE; do
case $profile in
SANDBOX-ADMIN|CENTRAL-ADMIN|OPLAGE-ADMIN|LVK-PROD-ADMIN| \
CENTRAL-288936206047|OPLAGE-978605098368|TELEPHONY-284669853159|CSS-PROD-037525244008|CSS-NONPROD-009919116310| \
CSS-BUILD-144590576402|DISTRIBUTIE-769369456184|PARADISE-PROD-691915824634|PARADISE-NONPROD-715510619576|IDE-PROD-179998496726| \
IDE-NONPROD-251435566196|IDE-BUILD-277447108860|LVK-PROD-314842100699|LVK-NONPROD-801408737207|LVK-BUILD-035288788583| \
MONITORING-PROD-912801296442|MONITORING-NONPROD-962625847340)

if ! assume "$profile"; then { echo "! Operation error SSO: GetRoleCredentials, StatusCode: 403. ! Api error ForbiddenException: No access.
! Check your profiles in .aws/config You are not authorized or not logged in to this account!" ; exit 1; }
fi

DATE=$( date +%Y-%m-%d-%H:%M:%S )

aws autoscaling update-auto-scaling-group --auto-scaling-group-name "eks-group1-d4c20e77-e698-9a21-2d4e-f48cce24e8c2" --min-size 0 --max-size 0 --desired-capacity 0

echo

echo
echo

echo
break
;;
*)
echo "Invalid AWS profile. Please select a valid AWS profile."
;;
esac
done
```

#### Trusted Advisor Checks
```shell
aws support describe-trusted-advisor-checks --output "json" --language "en" > trusted-advisor-checks.,json
```

#### Test Lambda
```shell
aws lambda invoke --function arn:aws:lambda:eu-west-1:314842100699:function:send-sms-lambda-prod-all--sendsmslambdaprod8DA040A-ASeKUpvJr1U3 \
--cli-binary-format raw-in-base64-out --payload '{"test":"payload"}' response.json

aws lambda invoke --function arn:aws:lambda:eu-west-1:314842100699:function:send-sms-lambda-prod-all--sendsmslambdaprod8DA040A-ASeKUpvJr1U3 \
--cli-binary-format raw-in-base64-out \
--message: 'LVK BE - PROD - TEST 4' \
--payload { 'AWS.SNS.SMS.SMSType': { DataType: 'String', StringValue: 'Transactional' },
            'AWS.SNS.SMS.SenderID': { DataType: 'String', StringValue: 'Oplage' },
            },
            PhoneNumber: ''
            }
 ]' response.json
```

#### Set Retention On Loggroups
```shell
#!/bin/sh

# https://docs.commonfate.io/granted/getting-started
alias assume="source assume"

# ySet your aws profile in the terminal
assume dpg-ide-prod-cf-179998496726

# Check
ID=$(aws sts get-caller-identity --query Account --output text)
ALIAS=$(aws iam list-account-aliases --query AccountAliases --output text)
echo "*** $ID - $ALIAS ***"

## find loggroups without retention
for GROUP in $(aws --output json logs describe-log-groups | jq -r '.logGroups[] | select (has("retentionInDays") | not).logGroupName')""
do
echo "$GROUP" > logs.json

# Uncomment if ok to set retention in days
#aws --_output json  logs put-retention-policy --log-group-name "$GROUP" --retention-in-days 14
done
```

#### Get Roles
````shell
#!/bin/sh

aws iam list-roles | jq '.Roles[] | {RoleName, RoleId, Arn, Description}'

aws iam list-roles | jq '[.Roles[] | {RoleName, RoleId, Arn, Description}]' > output.json
````

#### Test CloudWatch Alarm
```shell
#!/bin/sh
alias assume="source assume"

# Possible values:
# OK
# ALARM
# INSUFFICIENT_DATA
NAME="prod-csa-lvk-nl-targetgroup-b-is-down"
PROFILE="LVK-PROD-ADMIN-314842100699"

alias assume="source assume"
assume $PROFILE;

aws cloudwatch set-alarm-state \
--alarm-name "$NAME" \
--state-value OK \
--state-reason "testing the alarm state"

aws cloudwatch set-alarm-state --alarm-name "myalarm" --state-value ALARM --state-reason "testing purposes"
```

#### CloudWatch Set Retention
```shell
#!/bin/sh

# https://docs.commonfate.io/granted/getting-started
alias assume="source assume"
PROFILE="LVK-BUILD-ADMIN-035288788583"
assume $PROFILE;
alias assume="source assume"

# Check
ID=$(aws sts get-caller-identity --query Account --output text)
ALIAS=$(aws iam list-account-aliases --query AccountAliases --output text)
echo "*** $ID - $ALIAS ***"

## find loggroups without retention
for GROUP in $(aws --output json logs describe-log-groups | jq -r '.logGroups[] | select (has("retentionInDays") | not).logGroupName')""
do
echo "$GROUP" > logs.json

# Uncomment if ok to set retention in days
aws --output json  logs put-retention-policy --log-group-name "$GROUP" --retention-in-days 14
done
```

#### Decode Message
```shell
aws sts decode-authorization-message --encoded-message
```


