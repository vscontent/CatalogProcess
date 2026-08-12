del sprichards_final_lastweek.txt 
rename sprichards_final.txt sprichards_final_lastweek.txt
curl_n -o sprichards_final.zip -L ftp://upload:paBu+9-b@ftp.varconnect.com/Master_Catalog_Files/sprichards_final.zip
pkzipc -extract sprichards_final.zip
cd..
cd bat
 call sprichards.bat
