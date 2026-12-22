#!/bin/sh
export TERM=xterm-256color

pwd

echo "Check NPM status"
npm doctor

echo "Install latest Snyk package"
npm i -g snyk@latest

echo "Check AWS CDK status"
cdk  doctor

echo "Install latest AWS CDK package"
npm i -g aws-cdk@latest

echo "Check Homebrew status"
brew update

echo "Clean Homebrew packages"
brew cleanup -n

echo "Upgrade Homebrew packages"
brew upgrade
