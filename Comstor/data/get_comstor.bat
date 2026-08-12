rem y del  comstor_lastweek.csv
rem y rename  comstor.csv comstor_lastweek.csv
rem y curl_n -o  comstor.zip  -L ftp://upload:paBu+9-b@ftp.varconnect.com/Master_Catalog_Files/Comstor.zip
rem y pkzipc -extract comstor.zip

cd..
cd bats
call comstor_new.bat
