del teledynamics_lastweek.txt
rename teledynamics.txt teledynamics_lastweek.txt
curl_n -o teledynamics.zip -L ftp://upload:paBu+9-b@ftp.varconnect.com/Master_Catalog_Files/teledynamics.zip
pkzipc -extract teledynamics.zip

cd..
cd bat
call Teledynamics.bat
