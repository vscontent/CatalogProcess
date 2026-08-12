del swr_new_lastweek.csv
rename swr_new.csv swr_new_lastweek.csv

rem curl_n -o swr_new.csv -L -u vsswr_master:vs@swr@mstr789 ftp://ftp.varconnect.com/varstreet_master.csv

curl_n -o swr_new.csv -L -u VarStreet:hvL*5Wkg=e ftp://gw.distyworld.com/Products.csv

cd..
cd bat
call SWR_new.bat

rem cd K:\catalog\SuppliesWholesaler\ctl
rem sh swr_new.sh
rem call SWR_dquote.bat

