del dandh_lastweek.txt
ren dandh.txt dandh_lastweek.txt

curl_n -o dandh.zip -L ftp://upload:paBu+9-b@ftp.varconnect.com/Master_Catalog_Files/dandh.zip

pkzipc -extract dandh.zip


cd..
cd bats
call dh_part.bat


move K:\Catalog\dandh\ctls\dandh.bad K:\Catalog\dandh\data

cd..
cd data

ren dandh2.txt dandh2_lastweek.txt

ren dandh.bad dandh2.txt

cd..
cd bats
call dh_part2.bat

sqlplus vscatalog/vscatalog@vscatlog @K:\Catalog\dandh\dandh_dispart_staging_insert.sql
