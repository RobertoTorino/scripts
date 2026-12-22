#!/bin/bash

# -e exit immediately if a pipeline which may consist of a single simple command,
# returns a list or a compound command returns a non-zero status.

# -u treat unset variables and parameters other than the special parameters ‘@’ or ‘*’ as an error
# when performing parameter expansion. An error message will be written to the standard error,
# and a non-interactive shell will exit.

# -o set the option corresponding to option-name:
# allexport same as -a.
# braceexpand same as -B.
# set -euo pipefail

# CODEBUILD_RESOLVED_SOURCE_VERSION is not defined (i.e. local build or CodePipeline build),
# use the HEAD commit hash
commit=${CODEBUILD_RESOLVED_SOURCE_VERSION:-}

if [ -z "${commit}" ]; then
  commit="$(git rev-parse --verify HEAD)"
fi

cat > generated-build-info.json <<HERE
{
  "comment": "Generated at $(date -u +"%Y-%m-%dT%H:%M:%SZ") by generate.sh",
  "commit": "${commit:0:7}"
}
HERE
