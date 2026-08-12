del interwork_Lastweek.csv
rename interwork.csv interwork_Lastweek.csv

curl_n -o interwork.zip -L ftp://upload:paBu+9-b@ftp.varconnect.com/Master_Catalog_Files/interwork.zip

pkzipc -extract interwork.zip


cd..
cd bat
call Interwork.bat
