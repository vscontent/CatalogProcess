del spplynw_Lastweek.txt
rename spplynw.txt spplynw_Lastweek.txt
curl_n -o spplynw.zip -L ftp://upload:paBu+9-b@ftp.varconnect.com/Master_Catalog_Files/spplynw.zip
pkzipc -extract spplynw.zip

cd..
cd bats
call suppliesnetwork.bat
