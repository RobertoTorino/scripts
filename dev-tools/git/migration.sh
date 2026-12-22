dpg-repo-migrator migrate -t "$GITHUB_TOKEN" \
    -s distr-coordinator-service \
    -o DPG-Media-Consumer-Facing-Distribution \
    -i IT-110346 \
    -g distributie-squad \
    -b master

philipgithub

rm go.sum
go clean -modcache
go mod tidy

export GOTOOLCHAIN=auto
go mod tidy

rm -rf node_modules package-lock.json && npm cache clean --force
