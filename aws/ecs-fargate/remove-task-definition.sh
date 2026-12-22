#!/usr/bin/env bash

# replace <aws-region> and <task-definition-name> with your region and task definition name
# "aws ecs list-task-definitions <aws-region> --family-prefix <task-definition-name>"
# make it executable chmod +x ./remove-task-definition.sh
# run the script ./remove-task-definition.sh
# example _output.dir: Deregistering arn:aws:ecs:eu-west-1:978605098368:task-definition/Gremlin:3...

#{
#    "taskDefinitionArns": [
#        "arn:aws:ecs:eu-west-1:978605098368:task-definition/Gremlin:3"
#    ]
#}


get_task_definition_arns() {
  aws ecs list-task-definitions --region eu-west-1 --family-prefix Gremlin |
    jq -M -r '.taskDefinitionArns | .[]'
}

delete_task_definition() {
  local arn=$1

  aws ecs deregister-task-definition \
    --region eu-west-1 \
    --task-definition "${arn}" >/dev/null
}

for arn in $(get_task_definition_arns); do
  echo "Deregistering ${arn}..."
  delete_task_definition "${arn}"
done
