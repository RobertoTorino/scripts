#!/bin/sh

DATE=$( date +%Y-%m-%d-%H:%M:%S )
echo "$DATE"

speedtest --accept-gdpr

echo
printf '%.s─' $(seq 1 $(tput cols))

# exit script after 5 seconds
sleep 2
kill -15 $PPID
