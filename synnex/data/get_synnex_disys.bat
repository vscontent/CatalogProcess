del disys_lastweek.txt
mv disys.txt disys_lastweek.txt

curl_n -o 474083.zip -L ftp://u474083:zun083un@ftp.synnex.com/474083.zip

pkzipc -extract 474083.zip
mv 474083.ap disys.txt
