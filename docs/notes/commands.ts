// pip install truffleHog
// truffleHog --branch Master
//
//
// aws logs get-log-events --limit 10 --log-group-name "2022/01/19/[$LATEST]
// /bin/sh /Users/wolf003/IdeaProjects/__app-cdk-projects/scripts/costs-scripts/aws-costs.sh
//
//
// Run cdk context --reset KEY_OR_NUMBER to remove a context key. It will be refreshed on the next CDK synthesis run.
//
// aws --region "eu-west-1" ec2 describe-instances --query "Reservations[*].Instances[*].[InstanceId,PrivateIpAddress]" --output yaml
//
//
// aws ec2 --region "eu-west-1" --describe-instances \
//     --filters Name=tag-key,Values=Name, instance-state-name \
//     --query 'Reservations[*].Instances[*].{Instance:InstanceId,AZ:Placement.AvailabilityZone,Name:Tags[?Key==`Name`]|[0].Value}' \
//     --output table
//
//
// user_data.tpl script that will initialise 1st attached volume
// <powershell>
// $file = @"
// select disk 1
// attributes disk clear readonly
// online disk
// convert mbr
// create partition primary
// format quick fs=ntfs label="log"
// assign letter="d"
// "@
// Set-Content -Path ${env:TEMP}\diskpart -Value $file
// diskpart.exe /s ${env:TEMP}\diskpart
// </powershell>
// Initialise disks using EC2Launch script, it will set a new attached disk with Active flag
// <powershell>
// C:\ProgramData\Amazon\EC2-Windows\Launch\Scripts\InitializeDisks.ps1
// </powershell>
//
// select disk 1
// clean
// online disk
// convert gpt
// create partition msr
// format quick fs=ntfs label="data"
// assign letter="D"
