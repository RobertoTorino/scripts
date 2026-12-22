RENOVATE_LOG_LEVEL=debug renovate
GIT_SSH_COMMAND="ssh -vvv" RENOVATE_LOG_LEVEL=debug renovate

git ls-remote
git config --global --edit
printenv

git clone https://<your_bitbucket_username>:your_app_password@bitbucket.org/<your_bitbucket_username>/<your_repository>.git

curl -u your_bitbucket_username:your_app_password https://api.bitbucket.org/2.0/repositories/your_bitbucket_username

git credential-cache exit
git config --global credential.helper osxkeychain

git clone https://username:password@bitbucket.org/persgroep/cfd-renovate-poc.git

ssh -T git@bitbucket.org

git config --system --edit

remove all lines except:
awk '/"repository":/' autodiscover_list.json > autodiscover_list_new.json
