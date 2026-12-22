#!/usr/bin/env bash

# local change
git branch -a
git branch -m myfix

# remote change
git remote -v
git remote rename "oldName" "newName"

git push origin --delete myfix

git push origin -u bugfix
[new branch] bugfix -> bugfix

#On my own local environment, I had a bugfix branch incorrectly named bogfix:

#branch@rename  /c/git/github (bogfix)
#$ git branch -a
#* bogfix
#main
#While on the bogfix branch, the command to change the Git branch name, which requires the -m switch, is issued:

#branch@rename  /c/git/github (bogfix)
#git branch -m bugfix

#A quick request to show all branches shows that the command to change the Git branch name was successeful,
#as the bogfix branch was renamed to bugfix.

#ranch@rename  /c/git/github (bogfix)
#$ git branch -a
#* bugfix
#main
#Delete renamed Git branch from GitHub
#However, if this branch originated from a remote server like GitHub, BitBucket or GitLab,
# then the incorrectly named branch must be deleted. This can be done using one of the vendor’s online tools,
# or through the command line:

#branch@rename  /c/git/github (bogfix)
#$ git push origin --delete bogfix
#To https://github.com/learn-git-fast/git-branch-examples.git
#- [deleted] bogfix
#Then you can push the renamed Git branch remotely, and nobody will be wise to the fact that an incorrectly named branch ever existed:

#branch@rename  /c/git/gitub (bogfix)
#$ git push origin -u bugfix
#* [new branch] bugfix -> bugfix
#Renamed git branch set up to track remote branch 'bugfix' from 'origin'.
#And thats how easy it is to rename a Git branch locally and remotely.
