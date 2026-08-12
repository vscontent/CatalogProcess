sed  -e "s/, /|/g" Arbitech.csv > Arbitech_1.csv
sed  -e "s/,/	/g" Arbitech_1.csv > Arbitech_1.txt
sed  -e "s/|/, /g" Arbitech_1.txt > Arbitech.txt
