del im_canada_final_lastweek.txt
rename im_canada_final.txt im_canada_final_lastweek.txt

curl_n -o im_canada_final.zip -L ftp://upload:paBu+9-b@ftp.varconnect.com/Master_Catalog_Files/im_canada_final.zip

pkzipc -extract im_canada_final.zip

cd..
cd bats
call load_im2.bat
