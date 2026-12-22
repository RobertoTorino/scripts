# System Scripts

#### macOS: Empty Trash
```shell
#!/bin/sh

sudo rm -rf ~/.Trash/*
```
### Chmod
```shell
#!/bin/sh
# For aws cli debug use: aws "command" --debug.
#chmod all

find . -name "*.sh" -exec chmod 755 {} \;
```
