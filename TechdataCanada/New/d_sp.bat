GETPROD %1 %2 Prodcod.zip 


pkzipc -overwrite -fix -extract prodcod.zip

dbf2txt products products.txt
mv products.txt %3.txt
cut -f 1-7,9,15 -d"	" %3.txt > 11_%3.txt
sed -e "s/~//g" 11_%3.txt > %3.txt
del comcat.dbf
del comgrp.dbf
del comsub.dbf
del manuf.dbf
del prodaux.dbf
del PROMO_COL_HDRS.txt
del promos.txt
del products.dbf
del  *.zip
del  11_*.txt


call merge.bat %3
