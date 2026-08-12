del arbitech_lastweek.csv
rename arbitech.csv arbitech_lastweek.csv
curl_n -o arbitech.zip -L ftp://upload:paBu+9-b@ftp.varconnect.com/Master_Catalog_Files/arbitech.zip
pkzipc -extract arbitech.zip
cd..
cd bat
call arbitech.bat
