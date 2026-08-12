del Electrified_lastweek.txt
rename Electrified.txt Electrified_lastweek.txt
curl_n -o electrified.zip -L ftp://upload:paBu+9-b@ftp.varconnect.com/Master_Catalog_Files/electrified.zip
pkzipc -extract electrified.zip

cd..
cd bat
call Electrified.bat
