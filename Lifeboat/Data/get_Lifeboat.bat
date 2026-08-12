del Lifeboat_lastweek.csv
rename Lifeboat.csv Lifeboat_lastweek.csv

rem curl_n -o Lifeboat.csv -u "ftppcnet":"d586hr11" -L ftp://ftp.lifeboatdistribution.com/pricelist.csv

curl_n -o Lifeboat.csv -L  ftp://upload:paBu+9-b@ftp.varconnect.com/Master_Catalog_Files/Lifeboat.csv

cd..
cd bat
call Lifeboat.bat
