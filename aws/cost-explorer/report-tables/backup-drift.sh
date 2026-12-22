#!/bin/sh
.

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

cd ../logicutils/backup-drift || exit
cd ../../ || exit

# -1d won't expand directories if you have a directory name ending in .csv.gz,
# and will only display 1 entry per line with no header or other output.
# Redirecting stderr to /dev/null will prevent "No such file or directory" message.

if [[ "$(ls -1d scripts/output 2>/dev/null | wc -l)" -lt 1 ]];
then
exit 1;
fi

if ! mv -vf scripts/../_shared/output/* scriptsutils/backup-drift; then {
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

