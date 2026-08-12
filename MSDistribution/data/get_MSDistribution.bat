del MSDis_lastweek.txt
rename MSDis.txt MSDis_lastweek.txt
curl_n -o MSDis.txt -u vsmsdisti:ms@var@123 ftp://ftp.varconnect.com/price.txt

cd..
cd bat
call MSDistribution.bat
