#!/bin/sh

# chmod all .sh.

find . -name "*.sh" -exec chmod 755 {} \;
find . -name "*.php" -exec chmod 755 {} \;
