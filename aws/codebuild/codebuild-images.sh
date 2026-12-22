#!/bin/sh
# show your codebuild images (script for macos).

aws codebuild batch-get-projects --names $(aws codebuild list-projects --query "projects[*]" --output text) --query "projects[].[name, environment.image]" --output table

# use xdg to open the supported CodeBuild images webpage
[[ -x $BROWSER ]] && exec "$BROWSER" "$URL"
path=$(which xdg-open || which gnome-open) && exec "$path" "$URL"
if open -Ra "Google Chrome" --args --kiosk "$URL"; then
  open -na "Google Chrome" --args --kiosk "$URL"
else
  echo "no system browser installed"
fi
