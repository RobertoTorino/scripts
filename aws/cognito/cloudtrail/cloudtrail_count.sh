#!/bin/sh

#awk '/FORCE_CHANGE_PASSWORD/{++cnt} END {print cnt}' details.json > forcechange.txt
#awk ' BEGIN { print "[" ; }  { print " {\n" "   \"enabled\": \""   $1  "\"\n"  "  }" }   END { print "]" } ' forcechange.txt > forcechange.json

#awk '/Enabled": true/{++cnt} END {print cnt}' details.json > enabled_false.txt
#awk ' BEGIN { print "[" ; }  { print " {\n" "   \"enabled\": \""   $1  "\"\n"  "  }" }   END { print "]" } ' enabled_false.txt > enabled_false.json

#awk '/code_challenge_method/{++cnt} END {print cnt}' event_history.json > attributes.txt
#awk ' BEGIN { print "[" ; }  { print " {\n" "   \"enabled\": \""   $1  "\"\n"  "  }" }   END { print "]" } ' attributes.txt > attributes.json

KEYWORD01="2024-06"
#KEYWORD02="2024-08-02"
#KEYWORD03="2024-08-03"
#KEYWORD04="2024-08-04"
#KEYWORD05="2024-08-05"
#KEYWORD06="2024-08-06"
#KEYWORD07="2024-08-07"
#KEYWORD08="2024-08-08"
#KEYWORD09="2024-08-09"
#KEYWORD10="2024-08-10"
#KEYWORD11="2024-08-11"
#KEYWORD12="2024-08-12"
#KEYWORD13="2024-08-13"
#KEYWORD14="2024-08-14"
#KEYWORD15="2024-08-15"
#KEYWORD16="2024-08-16"
#KEYWORD17="2024-08-17"
#KEYWORD18="2024-08-18"
#KEYWORD19="2024-08-19"
#KEYWORD20="2024-08-20"
#KEYWORD21="2024-08-21"
#KEYWORD22="2024-08-22"
#KEYWORD23="2024-08-23"
#KEYWORD24="2024-08-24"
#KEYWORD25="2024-08-25"
#KEYWORD26="2024-08-26"
#KEYWORD27="2024-08-27"
#KEYWORD28="2024-08-28"
#KEYWORD29="2024-08-29"
#KEYWORD30="2024-08-30"
#KEYWORD31="2024-08-31"
# get the number of occurrences of the keyword

# grep "search_text" /path/to/your/file > output.txt && echo "Count: $(grep -o "search_text" /path/to/your/file | wc -l)" >> output.txt

grep -o $KEYWORD01 event1.csv | wc -l
#grep -o $KEYWORD02 event3.csv | wc -l
#grep -o $KEYWORD03 event3.csv | wc -l
#grep -o $KEYWORD04 event3.csv | wc -l
#grep -o $KEYWORD05 event3.csv | wc -l
#grep -o $KEYWORD06 event3.csv | wc -l
#grep -o $KEYWORD07 event3.csv | wc -l
#grep -o $KEYWORD08 event3.csv | wc -l
#grep -o $KEYWORD09 event3.csv | wc -l
#grep -o $KEYWORD10 event3.csv | wc -l
#grep -o $KEYWORD11 event3.csv | wc -l
#grep -o $KEYWORD12 event3.csv | wc -l
#grep -o $KEYWORD13 event3.csv | wc -l
#grep -o $KEYWORD14 event3.csv | wc -l
#grep -o $KEYWORD15 event3.csv | wc -l
#grep -o $KEYWORD16 event3.csv | wc -l
#grep -o $KEYWORD17 event3.csv | wc -l
#grep -o $KEYWORD18 event3.csv | wc -l
#grep -o $KEYWORD19 event3.csv | wc -l
#grep -o $KEYWORD20 event3.csv | wc -l
#grep -o $KEYWORD21 event3.csv | wc -l
#grep -o $KEYWORD22 event3.csv | wc -l
#grep -o $KEYWORD23 event3.csv | wc -l
#grep -o $KEYWORD24 event3.csv | wc -l
#grep -o $KEYWORD25 event3.csv | wc -l
#grep -o $KEYWORD26 event3.csv | wc -l
#grep -o $KEYWORD27 event3.csv | wc -l
#grep -o $KEYWORD28 event3.csv | wc -l
#grep -o $KEYWORD29 event3.csv | wc -l
#grep -o $KEYWORD30 event3.csv | wc -l
#grep -o $KEYWORD31 event3.csv | wc -l

