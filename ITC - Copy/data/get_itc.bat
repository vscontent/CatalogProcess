del itc_lastweek.csv
rename itc.csv itc_lastweek.csv
curl_n -o itc.csv -L ftp://"VSITC":"KY38^&8hgY32"@ftp.varconnect.com/PricingExportCustomerMonsterResults.csv

cd..
cd bat
call itc.bat
