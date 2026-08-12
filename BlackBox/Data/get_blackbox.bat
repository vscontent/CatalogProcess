REM del blackbox_lastweek.txt
REM rename  blackbox.txt  blackbox_lastweek.txt 
REM curl_n -o blackbox.txt -L ftp://VARStreet-L1:BlackBox1@transfer.blackbox.com/blackbox_{YYYMMDD}_193711402.txt

REM curl_n -o blackbox.txt -L ftp://upload:paBu+9-b@ftp.varconnect.com/content/96_6459.txt

REM curl_n -o blackbox.txt -L ftp://upload:paBu+9-b@ftp.varconnect.com/Master_Catalog_Files/blackbox_193711402.txt

cd..
cd bat
call Blackbox.bat
