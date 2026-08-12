del  ScanSource_lastweek.txt
rename ScanSource.txt ScanSource_lastweek.txt

curl_n -o ScanSource.txt -L sftp://azpsab2bintcus02.scsclinecard.varstreet:oVrsdQNy3OhstQGRIfadTfcdv2PtbBCm@catalog.scansource.com/master.txt  --insecure

CALL tab_issue.bat

cd..
cd bat
call  ScanSource.bat
