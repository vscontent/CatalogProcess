del blstr_lastweek.txt
rename blstr.txt blstr_lastweek.txt
curl_n -o blstr.zip -L ftp://upload:paBu+9-b@ftp.varconnect.com/Master_Catalog_Files/blstr.zip
pkzipc -extract blstr.zip

cd..
cd bat
call bluestar.bat
