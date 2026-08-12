del MAlabs_lastweek.csv
rename MAlabs.csv MAlabs_lastweek.csv 

curl_n -o MAlabs.zip -L ftp://upload:paBu+9-b@ftp.varconnect.com/Master_Catalog_Files/MAlabs.zip
pkzipc -extract MAlabs.zip

sed -f command.txt MAlabs.csv>temp.txt
mv temp.txt MALabs.csv

cd..
cd bat
call MAlabs.bat


