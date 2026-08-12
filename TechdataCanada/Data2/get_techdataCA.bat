del techdataCA_lastweek.txt
rename techdataCA.txt techdataCA_lastweek.txt
curl -o techdataCA.zip -L ftp://upload:paBu+9-b@ftp.varconnect.com/Master_Catalog_Files/techdataCA.zip
pkzipc -extract techdataCA.zip

cd..
cd bats
call tdcafrom71.bat
rem call load_td2.bat
