git branch -a
* master
  remotes/origin/HEAD -> origin/master
  remotes/origin/master
  remotes/origin/snyk-upgrade-0ef7faa00d11ebb072b0e0dd7189b7f7
  remotes/origin/snyk-upgrade-9e08a956fe398faaa2b13aea87b74c6a
  remotes/origin/snyk-upgrade-c5f849b40cac429d44231a44797fe74e
  remotes/origin/snyk-upgrade-cf0f61c743d773513c4e4812c340b3f2
  remotes/origin/snyk-upgrade-f2ee024277b4d17f65071aa99f733685

git checkout master
Already on 'master'
Your branch is up to date with 'origin/master'.

git branch -m main
git symbolic-ref HEAD refs/heads/main
git remote
origin
git push -u origin main
Total 0 (delta 0), reused 0 (delta 0), pack-reused 0
remote:
remote: Create pull request for main:
remote:   https://bitbucket.org/persgroep/csa-subscriptions-infrastructure/pull-requests/new?source=main&t=1
remote:
To bitbucket.org:persgroep/csa-subscriptions-infrastructure.git
 * [new branch]      main -> main
branch 'main' set up to track 'origin/main'.


git push origin --delete master

To bitbucket.org:persgroep/csa-subscriptions-infrastructure.git
 - [deleted]         master
wolf003@NLC02FX4SNMD6R csa-subscriptions-infrastructure %


When you create a repository on your DreamHost server, the primary branch is named master. This will continue to function normally on your DreamHost server without any issue.

However, it's recommended that going forward, you rename the primary branch name to main for your repositories. This will ensure future compatibility with other software programs as mentioned above.


Changing the primary branch to use 'main'
Newly created repositories use the name master as the primary branch. To ensure future compatibility, it's recommended you now update this branch name to main.

Check the name of your branch by running the following command on your home computer or DreamHost server.
[server]$ git branch -a
If there are multiple branches, the active branch will display a * to the left. If you see the primary branch is master, run the following commands to update it to main.
Make sure the active branch is master.
[server]$ git checkout master
Rename it using the -m option.
[server]$ git branch -m main
If the main branch exists for some reason, you can use -M to force the rename.

Finally, update symbolic refs to use main.
[server]$ git symbolic-ref HEAD refs/heads/main
Updating remote repositories
If you have pushed this local repository to a remote repository (such as github.com), you must push it again to reset the upstream branch.

Change REMOTENAME to the name of your remote repository. Run git remote to view existing remotes.

[server]$ git push -u REMOTENAME main
You should then delete the old master branch.

[server]$ git push REMOTEBRANCH --delete master
View the following link for further details.

https://git-scm.com/docs/git-branch


In 2021:
go to Repository Settings
Repository Settings menu item image
scroll down to Advanced
scroll down to Main Branch
choose the new branch from the dropdown
