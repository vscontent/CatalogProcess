del ingramcloud_lastweek.csv
ren ingramcloud.csv ingramcloud_lastweek.csv

curl_n -o ingramCloudfinal.zip -L ftp://upload:paBu+9-b@ftp.varconnect.com/Master_Catalog_Files/ingramCloudfinal.zip

pkzipc -extract ingramCloudfinal.zip

cd..
cd bats
call ingramcloud.bat
