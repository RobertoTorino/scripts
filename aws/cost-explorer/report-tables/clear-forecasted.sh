#!/bin/sh
.

AA="output-forecast/*"
CLEAN="clear_tables"

# Display menu to the user.
select clear in $CLEAN; do
# The basic syntax of the case...esac statement is to give an expression to evaluate and to execute several
# different statements based on the value of the expression.
# The interpreter checks each case against the value of the expression until a match is found.
# If nothing matches, a default condition will be used.
case $clear in
"clear_tables")

DATE=$( date "+%d-%m-%YT%H:%M:%S" )
echo "Date/time: $DATE"
echo

cd ../logic || exit

# Create the directory.
DIR="clear-forecast"_"$DATE"
# if dir does not exists create it
if
  [ ! -d "$DIR" ]
then
  mkdir -p "$DIR" && chmod -R 755 "$DIR"
fi

echo "Directory $DIR is created!"

if ! mv -vf $AA $DIR; then {
  echo " Operation error! Files and/or directories not found!";
  exit 1;
  }
fi

# horizontal line
printf '%.s─' $(seq 1 $(tput cols))
echo "Files moved to clear folder and tables successfully cleared! ✨ ✨ "
pwd
printf '%.s─' $(seq 1 $(tput cols))

echo
break
;;
*)
echo "Error! Please check your logs."
;;
esac
done

