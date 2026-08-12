del AbDistributing_lastweek.csv
rename AbDistributing.csv AbDistributing_lastweek.csv

rem curl_n  -o MasterFile.zip -L ftp://"VARSTREET":"VARSTREETABD"@ftp.abdistributing.com/MasterFile.zip

curl_n  -o 6213.zip -L ftp://"VARSTREET":"VARSTREETABD"@ftp.abdistributing.com/6213.zip

pkzipc -extract 6213.zip

rename 6213.csv AbDistributing.csv

cd..
cd bat
call AbDistributing.bat
