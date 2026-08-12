del ASIPartners_lastweek.csv
rename ASIPartners.csv ASIPartners_lastweek.csv
curl_n -o ASIPartners.zip -L ftp://upload:paBu+9-b@ftp.varconnect.com/Master_Catalog_Files/ASIPartners.zip
pkzipc -extract ASIPartners.zip


cd..
cd bat
ASIpartners.bat
