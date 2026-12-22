#!/bin/sh


# Color variables.
BOLD='\033[1m'
RED='\033[1;31m'
BRIGHT_RED='\033[1;91m'
GREEN='\033[1;32m'
BRIGHT_GREEN='\033[1;92m'
YELLOW='\033[1;33m'
BLUE='\033[1;34m'
BRIGHT_BLUE='\033[1;94m'
MAGENTA='\033[1;35m'
# Always clear the color after that.
CLEAR='\033[0m'
# Example:
# echo -e "The color is: ${RED}red!"

RESTORE="restore_the_tables"

# Display menu to the user.
select restore in $RESTORE; do
# The basic syntax of the case...esac statement is to give an expression to evaluate and to execute several
# different statements based on the value of the expression.
# The interpreter checks each case against the value of the expression until a match is found.
# If nothing matches, a default condition will be used.
case $restore in
"restore_the_tables")

DATE=$( date "+%d-%m-%Y %H:%M:%S" )
echo "Date/time: $DATE"
echo

# cd _logic/_output || exit
cd ../shared/output/output || exit
cd ../../ || exit

if ! mv -vf scriptsutils/backup/* scripts/../shared/output/; then {
  echo " Operation error! Files and/or directory not found!" ;
  exit 1;
  }
fi

# horizontal line
echo
echo "Files and tables successfully restored!✨ ✨ "

echo
break
;;
*)
echo "Error! Please check your logs."
;;
esac
done

