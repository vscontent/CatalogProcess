del digitek_lastweek.csv
rename digitek.csv digitek_lastweek.csv
curl_n -o digitek.zip -L ftp://upload:paBu+9-b@ftp.varconnect.com/Master_Catalog_Files/digitek.zip
pkzipc -extract digitek.zip

cd..
cd bat
call Digitek.bat
