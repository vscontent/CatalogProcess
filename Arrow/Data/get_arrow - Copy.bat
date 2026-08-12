del VSMASTER_lastweek.txt
rename VSMASTER.txt VSMASTER_lastweek.txt
curl -o VSMASTER.ZIP -L ftp://varstreet_master:Varstr33tm@ftp.eng.arrow.com/VSMASTER.ZIP
pkzipc -extract VSMASTER.ZIP 

cd..
cd bat
call arrow.bat
