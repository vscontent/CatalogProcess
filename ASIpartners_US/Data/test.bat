rem cut -f 1,14,15 -d"," asipartners_us.csv > rslt.csv
rem awk -F "," '{s += $5 + $8;} END { print s; }' rslt.csv > rslt2.csv
awk -F',' '{print $1","$12+$13+$14+$15+$16+$17+$18+$19+$20+$21+$22+$23}' asipartners_us.csv > rslt2.csv