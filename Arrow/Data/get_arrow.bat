del VSMASTER_lastweek.txt
rename VSMASTER.TXT VSMASTER_lastweek.txt
rem curl_n -o VSMASTER.ZIP -u "varstreet_master":"Varstr33tm" -L sftp://mft.arrow.com/VSMASTER.ZIP --insecure
curl_n -o VSMASTER.ZIP -u varstreet_master:baht7oem8asho0op! -L sftp://relay.arrow.com/MyHome/VSMASTER.ZIP --insecure
pkzipc -extract VSMASTER.ZIP 


del Arrow_lastweek.txt
rename Arrow.txt Arrow_lastweek.txt
curl_n -o Arrow.zip -L ftp://upload:paBu+9-b@ftp.varconnect.com/Master_Catalog_Files/Arrow.zip
pkzipc -extract Arrow.zip

cd..
cd bat
call arrow.bat
