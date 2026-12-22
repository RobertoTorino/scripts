#!/bin/bash

cd .. || exit

echo "delete node_modules folder"
rm -rvf node_modules

echo "delete package-lock.json"
rm -rvf package-lock.json

echo "delete cdk.out folder"
rm -rvf cdk.out

npm r npmlog@6.0.2
npm r read-package-json@6.0.4
npm r inflight@1.0.6
npm r glob@7.2.3
npm r rimraf@3.0.2
npm r glob@8.1.0
npm r rimraf@3.0.2

echo "clean npm cache"
npm cache clean --force
