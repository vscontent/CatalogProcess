del Essendant_new_lastweek.txt
rename Essendant_new.txt Essendant_new_lastweek.txt

del essendant_lastweek.txt
rename essendant.txt essendant_lastweek.txt

rem sqlplus vscatalog/vscatalog@vscatlog @K:\catalog\Essendant\data\essen.sql

rem call essen.bat
curl_n -o essendant.zip -L ftp://upload:paBu+9-b@ftp.varconnect.com/Master_Catalog_Files/essendant.zip
pkzipc -extract essendant.zip

cut -f 1,4,5,6,11,13,14,17,22,23,24,25,35,38,45,46,47,48,59,63,79,83,85,90 -d "	" essendant.txt > Essendant_new.txt 

cd..
cd bat
call Essendant.bat


