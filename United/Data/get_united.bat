del uns_lastweek.txt
rename uns.txt uns_lastweek.txt
curl_n -o uns.zip -L ftp://upload:paBu+9-b@ftp.varconnect.com/Master_Catalog_Files/uns.zip
pkzipc -extract uns.zip

cd..
cd bats
call us_part_new.bat
