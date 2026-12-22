git config --get remote.origin.url
In order to get more details about a particular remote, use the
git remote show [remote-name] command

To See Remote Url
git remote show origin

To See where you .git folder placed
git config --get remote.origin.url

use this command where you .git folder placed
git config --get remote.origin.url

if you are connected to network
git remote show origin
it will show you the URL that a local Git repository was originally cloned from.

alias git-repo="git config --get remote.origin.url | sed -e 's/:/\//g'| sed -e 's/ssh\/\/\///g'| sed -e 's/git@/https:\/\//g'"
alias git-pr="git config --get remote.origin.url | sed -e 's/:/\//g'| sed -e 's/ssh\/\/\///g'| sed -e 's/git@/https:\/\//g' | sed 's/....$//' | sed -ne 's/$/\/pulls &/p'"
add this expresion to .zshrc or .bashrcs on main directory

after you can use like

git-repo
git-pr
Share

To get the IP address/hostname of origin
For ssh:// repositories:

git ls-remote --get-url origin | cut -f 2 -d @ | cut -f 1 -d "/"
For git:// repositories:

git ls-remote --get-url origin | cut -f 2 -d @ | cut -f 1 -d ":"
