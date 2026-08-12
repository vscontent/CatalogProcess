del staples_lastweek.csv
rename staples.csv  staples_lastweek.csv

copy E:\catalog\staples\staples.csv  K:\Catalog\Staples\Data

rem curl_n -o staples.csv -L "sftp.varconnect.com/staples/staples.csv"  --user "vs7401:PQ!5^L7A1(df"

cd..
cd bat
call staples.bat

