del sprichards_lastweek.txt
rename sprichards.txt sprichards_lastweek.txt
curl -o sprichards.zip -L ftp://upload:paBu+9-b@ftp.varconnect.com/Master_Catalog_Files/sprichards.zip
pkzipc -extract sprichards.zip
cd..
cd bat
call sprichards.bat
