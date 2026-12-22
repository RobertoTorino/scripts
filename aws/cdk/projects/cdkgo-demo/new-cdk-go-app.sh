#!/bin/sh
# Set the terminal you use here: bash or zsh or another.
# Installs the latest AWS CDK. Only tested on macOS.

BRIGHT_GREEN='\033[1;92m'
CDKGO="CREATE_CDK_GO_APP"
DATE=$( date "+%d-%m-%YT%H:%M:%S" )
DIR="new-cdkgo-app"
echo "$BRIGHT_GREEN"

select cdkgo in $CDKGO; do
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
echo "$BRIGHT_GREEN""Removed old files"
fi

echo "Directory [ $DIR ] is created!"
cd "$DIR" || exit
 if command aws-cdk version &> /dev/null; then
     echo "⚠️""$BRIGHT_GREEN""CDK is already installed: $(cdk version)"
        echo "checking and installing update: $(npm i -g aws-cdk@latest)"
 	        echo "CDK installed successfully. ✨ ✨ "
 else
     echo "$BRIGHT_GREEN""Installing CDK: $(npm i -g aws-cdk@latest)"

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

echo "$BRIGHT_GREEN""Initializing app, using Go"
cdk init --language=go

echo "$BRIGHT_GREEN""Configuring the app"
cd || exit
cp -rf new-cdkgo-app ~/new-cdkgo-app/new-cdkgo-app.go
cp -rf new-cdkgo-app-test ~/new-cdkgo-app/new-cdkgo-app-test.go
cp -rf gitignore ~/new-cdkgo-app/.gitignore

cd ${DIR} || exit

go get new-cdkgo-app
go mod download github.com/aws/aws-cdk-go/awscdk/v2
go mod download github.com/aws/aws-cdk-go/awscdk/v2/awss3
go mod download github.com/aws/aws-sdk-go-v2/config
go mod download github.com/aws/aws-sdk-go-v2/service/iam
go mod download github.com/aws/aws-sdk-go-v2/service/sts
go mod download github.com/aws/constructs-go/constructs/
go mod download github.com/aws/jsii-runtime-go

go get new-cdkgo-app
go mod init
# Clean up Go
go mod tidy
# Build the Go executable
GOOS=linux GOARCH=amd64 go build -o bootstrap
zip --junk-paths bootstrap.zip bootstrap

echo "$BRIGHT_GREEN""Test the stack(s):"
cdk synth -q
go test -v

echo "$YELLOW""Add and commit changes to git"
git add .

#git commit -m "First commit for the new-cdk-app repository."
git log

echo "$BRIGHT_GREEN""List the stack(s):"
cdk synth -q
cdk ls

open .

# Exit script.
kill -15 $PPID
