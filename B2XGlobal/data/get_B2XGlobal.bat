del B2XGlobal_lastweek.csv
rename B2XGlobal.csv B2XGlobal_lastweek.csv

curl_n -o B2XGlobal.zip -L ftp://upload:paBu+9-b@ftp.varconnect.com/Master_Catalog_Files/B2XGlobal.zip

pkzipc -extract B2XGlobal.zip

cd..
cd bat
call B2XGlobal.bat
