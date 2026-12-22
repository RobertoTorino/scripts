brew install gh

find ./ -name '.git'
rm -rvf '*.git'

git init -b main
git add . && git commit -m "initial commit"
gh repo create
git branch -M main
git remote add origin https://github.com/RobertoTorino/_my-projects.git
git push -u origin main

echo "# _my-projects" >> README.md
git init
git add README.md
git commit -m "first commit"
git branch -M main
git remote add origin https://github.com/RobertoTorino/_my-projects.git
git push -u origin main
