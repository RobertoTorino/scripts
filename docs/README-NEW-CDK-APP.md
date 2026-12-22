# Script to make a simple AWS CDK App

```shell
#!/bin/sh

# Installs the latest AWS CDK. Only tested on macOS.
export TERM=xterm-256color
# set -e

YELLOW='\033[1;33m'
CDK="CREATE_CDK_APP"
DATE=$( date "+%d-%m-%YT%H:%M:%S" )
DIR="new-cdk-app"
echo "$YELLOW"

select cdk in $CDK; do
case $cdk in
"CREATE_CDK_APP")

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
fi

echo "Directory [ $DIR ] is created!"
cd "$DIR" || exit
 if command aws-cdk version &> /dev/null; then
     echo "⚠️""$YELLOW""CDK is already installed: $(cdk version)"
        echo "checking and installing update: $(npm i -g aws-cdk@latest)"
 	        echo "CDK installed successfully. ✨ ✨ "
 else
     echo "$YELLOW""Installing CDK: $(npm i -g aws-cdk@latest)"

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

echo "$YELLOW""Initializing app, using Typescript"
cdk init app --language typescript

echo "$YELLOW""Build the app"
npm run build

echo "$YELLOW""List the stack(s)"
cdk ls

# Exit script.
kill -15 $PPID
```
