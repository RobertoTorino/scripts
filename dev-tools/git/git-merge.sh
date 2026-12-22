# Switch to the master branch
git checkout master

# Pull the latest changes to ensure you're up to date
git pull origin master

# Merge the develop branch into master
git merge develop

# Push the updated master branch to the remote server
git push origin master

# For a Hard Reset
git checkout main
# Reset the branch to the specific commit
git reset --hard 889078a2f04c5271bbdbc9a63ef4ded7005e75b1
