del techdata_all_lastweek.txt
rename techdata_all.txt techdata_all_lastweek.txt
curl_n -o techdata.zip -L ftp://upload:paBu+9-b@ftp.varconnect.com/Master_Catalog_Files/techdata.zip
pkzipc -extract techdata.zip

cd..
cd bats
call load_td2.bat
