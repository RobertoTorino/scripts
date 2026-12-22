# AWK Command Reference

### awk '{$1=$1};'

#### Description

remove leading and trailing whitespace

### awk '/Resources/' file.txt

#### Description

Regex to find something in lines

### awk '{ print FNR " " $0 };'

#### Description

Print line numbers

### \> to file

#### Description

Redirect output to file. If the destination file does not exist, it will be created.
