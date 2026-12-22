#!/bin/bash

VAULT_NAME=" "

aws backup list-recovery-points-by-backup-vault \
    --backup-vault-name "$VAULT_NAME" \
    --query 'RecoveryPoints[*].RecoveryPointArn' \
    --output text | tr '\t' '\n' | while read -r arn; do
        if [ -n "$arn" ]; then
            echo "Deleting: $arn"
            aws backup delete-recovery-point \
                --backup-vault-name "$VAULT_NAME" \
                --recovery-point-arn "$arn"
        fi
done
