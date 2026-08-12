del synnex_all_lastweek.txt
rename synnex_all.txt synnex_all_lastweek.txt
curl_n -o synnex_final.zip -L ftp://upload:paBu+9-b@ftp.varconnect.com/Master_Catalog_Files/synnex_final.zip
pkzipc -extract synnex_final.zip

rem call get_synnex_disys.bat

cd..
cd bats
call synnex.bat