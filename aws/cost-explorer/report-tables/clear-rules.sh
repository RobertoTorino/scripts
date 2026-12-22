#!/bin/sh
.

CLEAN="clear_the_tables"

# Display menu to the user.
select clear in $CLEAN; do

case $clear in
"clear_the_tables")

DATE=$( date "+%d-%m-%YT%H:%M:%S" )
echo "Date/time: $DATE"
echo

cd ../logic || exit

if ! command rm -vf output-rules/*.json;
then {
  echo " Operation error! Files and/or directories not found!";
  exit 1;
  }
fi

# horizontal line
printf '%.s─' $(seq 1 $(tput cols))
echo

break
;;
*)
echo "Error! Please check your logs."
;;
esac
done

