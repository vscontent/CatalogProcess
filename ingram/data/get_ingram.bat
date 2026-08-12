del ingram_final_lastweek.txt
ren ingram_final.txt ingram_final_lastweek.txt

curl_n -o ingram_final.zip -L ftp://upload:paBu+9-b@ftp.varconnect.com/Master_Catalog_Files/ingram_final.zip

pkzipc -extract ingram_final.zip

call LF_ISSUE.bat

cd..
cd bats
call im_partfull2.bat
