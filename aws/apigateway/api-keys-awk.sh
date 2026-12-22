#!/bin/bash -xe

awk '!/"application,/' keys.json > tmpfile && mv tmpfile api-keys.json
