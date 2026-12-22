#!/bin/sh

abspath ()
{
case "${1}" in
    [./]*)
    local ABSPATH="$(cd ${1%/*}; pwd)/"
    echo "${ABSPATH/\/\///}"
    ;;
    *)
    echo "${PWD}/"
    ;;
esac
}

CURRENT_PATH=`abspath ${0}`
PATH=$PATH:$CURRENT_PATH
cd ~ || return
pwd
aws sts get-caller-identity --query Account --output text & aws iam list-account-aliases --query AccountAliases --output text
