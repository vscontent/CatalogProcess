cut -f 1-7,9,15 -d"	" %1.txt > ALL_TD.txt
rem sed -e "s/~//g" y.txt > %1.txt

sort -u -k6 -t"	" x1.txt x2.txt > y2.txt

sort -u -k6 -t "	" %.txt >> TD_PART.txt
