#!/bin/sh

MONTH_FIRST_DAY=$( date -v1d -v-1m +%Y-%m-%d )
MONTH_LAST_DAY=$( date -v1d -v-1d -v+1m -v-1m +%Y-%m-%d )

echo "[\"$MONTH_FIRST_DAY"  "-" "$MONTH_LAST_DAY\"]" > x-period.json
