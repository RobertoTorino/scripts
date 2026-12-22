#!/bin/bash -xe

aws ec2 modify-image-attribute \
--image-id ami-08d3316fa2f0d772f \
--launch-permission "Add=[{UserId=612872225103}]"
