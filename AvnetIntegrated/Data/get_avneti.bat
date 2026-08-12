del avnet_lastweek.txt
rename avnet.txt avnet_lastweek.txt
REM curl_n -o avnet.zip -L ftp://upload:paBu+9-b@ftp.varconnect.com/Master_Catalog_Files/avnet.zip
pkzipc -extract avnet.zip

cd..
cd bat
call avnetintegrated.bat

