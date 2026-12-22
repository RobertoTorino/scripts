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

BACKUP="backup_the_tables"

# Display menu to the user.
select backup-ec2 in $BACKUP; do
# The basic syntax of the case...esac statement is to give an expression to evaluate and to execute several
# different statements based on the value of the expression.
# The interpreter checks each case against the value of the expression until a match is found.
# If nothing matches, a default condition will be used.
case $backup in
"backup_the_tables")

DATE=$( date "+%d-%m-%Y %H:%M:%S" )
echo "Date/time: $DATE"
echo

# cd scriptsutils/backup-ec2 || exit
cd ../logicutils/backup-ec2 || exit
cd ../../ || exit

# -1d won't expand directories if you have a directory name ending in .csv.gz,
# and will only display 1 entry per line with no header or other _output.
# Redirecting stderr to /dev/null will prevent "No such file or directory" message.

if [[ "$(ls -1d scripts/output 2>/dev/null | wc -l)" -lt 1 ]];
then
exit 1;
fi

if ! mv -vf scripts/../shared/output/* scriptsutils/backup-ec2; then {
  echo " Operation error! Files and/or directories not found!" ;
  exit 1;
  }
fi

# horizontal line
printf '%.s─' $(seq 1 $(tput cols))
echo "Files moved to backup folder and tables successfully cleared! ✨ ✨ "
printf '%.s─' $(seq 1 $(tput cols))

echo
break
;;
*)
echo "Error! Please check your logs."
;;
esac
done

