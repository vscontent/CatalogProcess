del compaqd_lastweek.txt
rename compaqd.txt compaqd_lastweek.txt
curl_n -o compaqd.zip -L ftp://upload:paBu+9-b@ftp.varconnect.com/Master_Catalog_Files/compaqd.zip
pkzipc -extract compaqd.zip

cd..
cd bats
call cq_data.bat
