REM del ors_lastweek.csv
REM rename ors.csv ors_lastweek.csv
REM curl_n -o ors.zip -L sftp://clearhdw:46!w6GrT@mft.bution.com/ORS-Syndication-Core-Content/ORS_report.zip  --insecure
REM pkzipc -extract ors.zip

REM del ors.zip
REM del "ORS_Core-Content*_Expanded.csv"
REM del SyndicationAllCSVImages.zip
REM rename "ORS_Core-Content*.csv" ors.csv

cd..
cd bat
call ORS.bat

