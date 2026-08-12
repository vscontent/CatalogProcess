del clover_lastweek.txt
rename clover.txt clover_lastweek.txt
curl_n -o clover.zip -L ftp://vsclover:XC1nMVJw@ftp.varconnect.com/VarStreetMasterFile.txt.zip
pkzipc -extract clover.zip

ren VarStreetMasterFile.txt clover.txt

cd..
cd bat
call clover.bat