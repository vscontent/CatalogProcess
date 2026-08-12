del telquest_lastweek.csv
rename telquest.csv telquest_lastweek.csv
curl_n -o telquest.csv -L "ftp://telquestftp.com/searchresults.csv"  --user "varstreet@telquestftp.com:telquestinventoryaccess"

cd..
cd bat
call telquest.bat

