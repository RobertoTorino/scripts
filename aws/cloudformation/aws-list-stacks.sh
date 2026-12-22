#!/usr/bin/env bash

  aws cloudformation list-stacks                      \
    --stack-status                                    \
      CREATE_COMPLETE                                 \
      CREATE_FAILED                                   \
      CREATE_IN_PROGRESS                              \
      DELETE_FAILED                                   \
      DELETE_IN_PROGRESS                              \
      IMPORT_IN_PROGRESS                              \
      IMPORT_COMPLETE                                 \
      IMPORT_ROLLBACK_IN_PROGRESS                     \
      IMPORT_ROLLBACK_FAILED                          \
      IMPORT_ROLLBACK_COMPLETE                        \
      REVIEW_IN_PROGRESS                              \
      ROLLBACK_COMPLETE                               \
      ROLLBACK_FAILED                                 \
      ROLLBACK_IN_PROGRESS                            \
      UPDATE_COMPLETE                                 \
      UPDATE_COMPLETE_CLEANUP_IN_PROGRESS             \
      UPDATE_FAILED                                   \
      UPDATE_IN_PROGRESS                              \
      UPDATE_ROLLBACK_COMPLETE                        \
      UPDATE_ROLLBACK_COMPLETE_CLEANUP_IN_PROGRESS    \
      UPDATE_ROLLBACK_FAILED                          \
      UPDATE_ROLLBACK_IN_PROGRESS                     \
    --query "StackSummaries[${stack_names:+?contains(['${stack_names// /"','"}'], StackName)}][
               StackName ,
               StackStatus,
               CreationTime,
               LastUpdatedTime || 'NEVER_UPDATED',
               ( RootId && 'NESTED') || 'NOT_NESTED'
             ]"                                       \
    --output text       |
  grep -E -- "$filters" |
  LC_ALL=C sort -b -k 3 |
  column -s$'\t' -t
