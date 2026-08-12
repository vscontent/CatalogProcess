rem del nectron_lastweek.txt
rem rename nectron.txt nectron_lastweek.txt
rem curl_n -o nectron.txt -L ftp://vsnectron:74bzFDvw@ftp.varconnect.com/MONSTER_TECHNOLOGY_CATALOG.txt

 curl_n -o nectron.zip -L ftp://upload:paBu+9-b@ftp.varconnect.com/Master_Catalog_Files/nectron.zip
 pkzipc -extract nectron.zip

cd..
cd bat
call Nectron.bat