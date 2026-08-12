del Arlington_lastweek.csv
rename Arlington.csv Arlington_lastweek.csv
curl_n -o Arlington.zip -L ftp://upload:paBu+9-b@ftp.varconnect.com/Master_Catalog_Files/Arlington.zip
pkzipc -extract Arlington.zip

cd..
cd bat
call Arlington.bat

