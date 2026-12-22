# first check if the tag exists in ECR.
# If it exists I the script terminated.
# If it does not exist the docker image is build and pushed to ECR:

# image: atlassian/pipelines-awscli
# script:
imageExists=`aws ecr list-images --repository-name <your repo name> --query "imageIds[?imageTag=='<your tag>'].imageTag" --output text`
if [ -n "$imageExists" ]; then exit 0; fi # Yes: exit this script
  # No: build image and push to ECR
docker buid ....
}}{{pipe: atlassian/aws-ecr-push-image:2.0.0
