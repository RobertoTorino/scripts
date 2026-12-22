#!/usr/bin/env bash

    aws cloudformation estimate-template-cost \
        --template-body file://template.yaml
