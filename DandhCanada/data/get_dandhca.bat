del dandhcanada_lastweek.txt
rename dandhcanada.txt dandhcanada_lastweek.txt
curl_n -o dandhcanada.zip -L ftp://upload:paBu+9-b@ftp.varconnect.com/Master_Catalog_Files/dandhcanada.zip
pkzipc -extract dandhcanada.zip

cd..
cd bats
call dh_ca.bat