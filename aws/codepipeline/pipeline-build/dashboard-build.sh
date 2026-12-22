#!/bin/bash

DATEANDTIME=$(date)
echo " ℹ️ pre-build started at: $DATEANDTIME"
echo "----------------------------------------------------------------------------------"

npm config set fund false
echo " ℹ️  install npm: "
rm -rf node_modules
rm -rf package-lock.json
npm cache verify
npm cache clean --force ; npm i

echo "----------------------------------------------------------------------------------"

echo " ℹ️ install cdk: " ; npm i -g aws-cdk ; cdk --version
echo "----------------------------------------------------------------------------------"

echo " ℹ️ install-package-checker" npm i -g npm-check-updates
echo " ℹ️ check-all-packages" npm-check-updates -u
echo " ℹ️ upgrade-clean-install" npm-check-updates -u && npm ci
echo "----------------------------------------------------------------------------------"

echo " ℹ️ build resources " ; npm run tsc-build
echo "----------------------------------------------------------------------------------"

echo " ℹ️ synthesize cdk project " ; cdk synth -q
echo "----------------------------------------------------------------------------------"

echo " ℹ️ show synthesized cdk stacks " ; cdk ls
echo "----------------------------------------------------------------------------------"

echo " ℹ️ show current dir " ; pwd
echo "----------------------------------------------------------------------------------"

echo " ℹ️ Install Node "
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.0/install.sh | bash
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"
. "$NVM_DIR/nvm.sh" && nvm install 16.13.2

echo " ℹ️ Node version" ; node -e "console.log('Running Node.js ' + process.version)"
echo "----------------------------------------------------------------------------------"

echo "----------------------------------------------------------------------------------"
echo " ✅ Pre-build finished! ✨ ✨ "
echo "----------------------------------------------------------------------------------"
