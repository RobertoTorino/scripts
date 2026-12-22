#!/bin/sh

#chflags nohidden ~/Library
cd || exit
ls -ls

cd "/Library/Application Support" || exit
rm -rvf Google
cd .. || exit

cd Caches || exit
rm -rvf Google
cd .. || exit

rm -rvf com.google.Chrome
cd .. || exit

rm -rvf Google
