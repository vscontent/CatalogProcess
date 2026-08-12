del itc_lastweek.csv
rename itc.csv itc_lastweek.csv
REM curl_n -o itc.csv -L ftp://"VSITC":"KY38^&8hgY32"@ftp.varconnect.com/PricingExportCustomerMonsterResults.csv

curl_n --disable-epsv -o itc_900009082.zip -L ftp://"10004499":"mdigital"@gw.distyworld.com/itc_900009082.zip

pkzipc -extract itc_900009082.zip
 
rename var900009082.csv itc.csv

cd..
cd bat
call itc.bat
