REM del telquest_lastweek.csv
REM rename telquest.csv telquest_lastweek.csv
REM curl_n -o telquest.csv -L "ftp://telquestftp.com/searchresults.csv"  --user "varstreet@telquestftp.com:telquestinventoryaccess"

cd..
cd bat
call telquest.bat

