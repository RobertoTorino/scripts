#!/bin/sh
# Set the terminal you use here: bash or zsh or another.
# Installs the latest AWS CDK. Only tested on macOS.

CDK_GO="CREATE_CDK_GO_APP"
DATE=$( date "+%d-%m-%YT%H:%M:%S" )
DIR="cdk-go-app"

select cdkgo in $CDK_GO; do
case $cdkgo in
"CREATE_CDK_GO_APP")

echo "Date/time: $DATE"
cd || exit
# if dir does not exists create it
if
  [ ! -d "$DIR" ]
then
  mkdir -p "$DIR" && chmod -R 755 "$DIR"
else
	rm -rvf "$DIR"
  mkdir -p "$DIR" && chmod -R 755 "$DIR"
echo "Removed old files"
fi

echo "Directory [ $DIR ] is created!"
cd "$DIR" || exit
 if command aws-cdk version &> /dev/null; then
     echo "⚠️""CDK is already installed: $(cdk version)"
        echo "checking and installing update: $(npm i -g aws-cdk@latest)"
 	        echo "CDK installed successfully. ✨ ✨ "
 else
     echo "Installing CDK: $(npm i -g aws-cdk@latest)"

if command -v cdk &> /dev/null; then
    echo "CDK installed successfully. ✨ ✨ "
    echo "Using AWS CDK: $(cdk version)"
else
    echo "Error: CDK installation failed."
    exit 1
fi
 fi

echo
break
;;
*)
echo "Error! Please check your logs."
;;
esac
done

echo "Initializing app, using Go"
cdk init --language=go

echo "Configuring the app"

#go get cdk-go-app
#go mod download github.com/aws/aws-cdk-go/awscdk/v2
#go mod download github.com/aws/aws-cdk-go/awscdk/v2/awss3
#go mod download github.com/aws/aws-cdk-go/awsec2/v2
#go mod download github.com/aws/aws-sdk-go-v2/config
#go mod download github.com/aws/aws-sdk-go-v2/service/iam
#go mod download github.com/aws/aws-sdk-go-v2/service/sts
#go mod download github.com/aws/constructs-go/constructs/
#go mod download github.com/aws/jsii-runtime-go

go mod init cdk-go-app
# Clean up Go
go mod tidy
# Build the Go executable
GOOS=linux GOARCH=amd64 go build -o bootstrap
zip --junk-paths bootstrap.zip bootstrap

echo "Synth the stack"
cdk synth
