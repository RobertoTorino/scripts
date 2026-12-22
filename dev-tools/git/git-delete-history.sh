1.Create and switch to an orphan branch:
Creates a branch without any commit history.
git checkout --orphan temp_branch

2.Stage and commit all files:
git add -A
git commit -m "Initial commit"

3.Delete the old main branch:
git branch -D main

4.Rename the current branch to main:
git branch -m main

5.Force push to your remote repository:Destructive action - overwrites remote history.
git push -f origin main


Option 2: Remove Specific Files or Keys from History
If you committed sensitive data (e.g., .env, passwords, or large binaries)
and need to strip those files from every past commit,
use git-filter-repo (the official tool recommended by Git).

1.Install git-filter-repo:
pip install git-filter-repo

2.Remove the file from all history:
Replace path/to/file with the path to the sensitive file:
git filter-repo --invert-paths --path path/to/file

3.Force push changes to remote:
git-filter-repo removes remote origins by default to prevent accidental overwrites.
Re-add your origin and force push:
git remote add origin <your-repo-url>
git push origin --force --all

Option 3: Delete the .git Folder (Local Only)
If you simply want to start a brand-new local Git repository from scratch:
Delete the local Git history folder
rm -rf .git

# Re-initialize Git
git init
git add .
git commit -m "Initial commit"

# Link to remote and force push
git remote add origin <your-repo-url>
git push -f origin main