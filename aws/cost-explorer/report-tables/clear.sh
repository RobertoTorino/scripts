#!/bin/sh
.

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

CLEAN="clear_the_tables"

# Display menu to the user.
select clear in $CLEAN; do
# The basic syntax of the case...esac statement is to give an expression to evaluate and to execute several
# different statements based on the value of the expression.
# The interpreter checks each case against the value of the expression until a match is found.
# If nothing matches, a default condition will be used.
case $clear in
"clear_the_tables")

DATE=$( date "+%d-%m-%YT%H:%M:%S" )
echo "Date/time: $DATE"
echo

# Create the directory.
DIR="tables_cleared"_"$DATE"
# if dir does not exists create it
if
  [ ! -d "$DIR" ]
then
  mkdir -p "$DIR" && chmod -R 755 "$DIR"
fi

# From _logic dir (scriptsutils) to main dir ().
cd .././ || exit
echo "Directory $DIR is created!"
pwd
pwd
ls -la

if ! mv -vf scripts/../shared/output/* scriptsutils/$DIR; then {
  echo " Operation error! Files and/or directories not found!";
  exit 1;
  }
fi

# horizontal line
printf '%.s─' $(seq 1 $(tput cols))
echo "Files moved to clear folder and tables successfully cleared! ✨ ✨ "
printf '%.s─' $(seq 1 $(tput cols))

echo
break
;;
*)
echo "Error! Please check your logs."
;;
esac
done

