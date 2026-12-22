#!/usr/bin/env bash

awk 'BEGIN {$1=$1};' "RESOURCES-OPLAGE.json"
