del sx_canada_lastweek.txt
rename sx_canada.txt sx_canada_lastweek.txt
curl_n -o sx_canada_final.zip -L ftp://upload:paBu+9-b@ftp.varconnect.com/Master_Catalog_Files/sx_canada_final.zip
pkzipc -extract sx_canada_final.zip

rem call get_synnexcan_disys.bat

cd..
cd bats
rem call sx_part.bat
rem call sx_disys.bat
call synnexca.bat