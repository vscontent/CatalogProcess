del bandh_lastweek.txt
rename bandh.txt bandh_lastweek.txt


set dates=%date:~0,2%
set /A day  =%dates% - 1
set /A month=%date:~3,2%
set /A year =%date:~6,4%

echo %year%%month%%day%



curl_n -o bandh.txt -u "vsbandh":"ASD@1234" -L ftp://ftp.varconnect.com/issi_catalog_feed_%year%%month%%day%.txt


cd..
cd bat
call bandh.bat


