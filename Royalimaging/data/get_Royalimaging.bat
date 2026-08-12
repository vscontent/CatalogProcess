del RoyalImaging_lastweek.txt
rename RoyalImaging.txt RoyalImaging_lastweek.txt
rem curl_n -o RoyalImaging.txt -u "vsroyalimaging":"QazQwe@1234" -L ftp://ftp.varconnect.com/01-MON002_08092017.txt

curl_n -o RoyalImaging.zip -L ftp://upload:paBu+9-b@ftp.varconnect.com/Master_Catalog_Files/RoyalImaging.zip

pkzipc -extract RoyalImaging.zip 

cd..
cd bat
call Royalimaging.bat
