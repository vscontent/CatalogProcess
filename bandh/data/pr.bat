
set dates=%date:~0,2%

echo %dates%

set /A day  =%dates% - 1

echo %day%

set /A day  =%dates% - 1
set /A month=%date:~3,2%
set /A year =%date:~6,4%
echo %day%%month%%year%
echo %year%%month%%day%



curl_n -o BandH.txt -u "vsbandh":"ASD@1234" -L ftp://ftp.varconnect.com/issi_catalog_feed_%year%%month%%day%.txt