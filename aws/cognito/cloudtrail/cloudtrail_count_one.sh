#!/bin/sh

KEYWORD01="SamsungBrowser"
KEYWORD02="iPhone"
KEYWORD03="Android"
KEYWORD04="Win64"
KEYWORD05="OS 17"
KEYWORD06="OS 16"
KEYWORD07="OS 15"
KEYWORD08="OS 14"

# get the number of occurrences of the keyword
grep -o "$KEYWORD01" event3.csv | wc -l
grep -o "$KEYWORD02" event3.csv | wc -l
grep -o "$KEYWORD03" event3.csv | wc -l
grep -o "$KEYWORD04" event3.csv | wc -l
echo "iPhone OS"
grep -o "$KEYWORD05" event3.csv | wc -l
grep -o "$KEYWORD06" event3.csv | wc -l
grep -o "$KEYWORD07" event3.csv | wc -l
grep -o "$KEYWORD08" event3.csv | wc -l
