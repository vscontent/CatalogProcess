rm -f imagestar.zip
del imagestar_lastweek.csv
rename imagestar.csv imagestar_lastweek.csv
curl_n -o imagestar.zip -L ftp://upload:paBu+9-b@ftp.varconnect.com/Master_Catalog_Files/imagestar.zip
pkzipc -extract imagestar.zip

cd..
cd bat
call PrinterEssential.bat
