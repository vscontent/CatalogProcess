del new_eReplacementsC_lastweek.csv
rename new_eReplacementsC.csv new_eReplacementsC_lastweek.csv
REM curl_n -o eReplacementsC.csv  -L ftp://upload:paBu+9-b@ftp.varconnect.com/Master_Catalog_Files/eReplacementsC.csv

curl_n -o new_eReplacementsC.csv -u ftptierw:Happy2019!$ -L ftp://ftp.ereplacements.com/er_product_catalog.csv

cd..
cd bat
REM call ereplace.bat

call new_er.bat