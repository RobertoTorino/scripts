ORG="DPG-Media-Consumer-Facing-Distribution"
TEAM="distributie-squad"
LABEL="distribution"

echo "Fetching repositories for team: $TEAM..."
# 1. Get ONLY the repos your team has access to
TEAM_REPOS=$(gh api orgs/$ORG/teams/$TEAM/repos --paginate -q '.[].name')

echo "Checking those repos for the '$LABEL' label..."
echo "------------------------------------------------"

# 2. Loop through your team's repos and check for the label
for REPO in $TEAM_REPOS; do
  if ! gh api repos/$ORG/$REPO/labels/$LABEL --silent 2>/dev/null; then
    echo "Missing in: $REPO"
  fi
done

echo "------------------------------------------------"
echo "Done!"
