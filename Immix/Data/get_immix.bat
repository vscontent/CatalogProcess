
rem y del VARST_IMX_MASTER_lastweek.txt
rem y rename VARST_IMX_MASTER.TXT VARST_IMX_MASTER_lastweek.txt
rem curl -o VARST_IMX_MASTER.ZIP -L ftp://VARST_IMX_MASTER:ILGnU4KKoRUAycK@ftp.eng.arrow.com/VARST_IMX_MASTER.ZIP

rem curl_n -o VARST_IMX_MASTER.ZIP -u "VARST_IMX_MASTER":"ILGnU4KKoRUAycK" -L sftp://mft.arrow.com/myhome/VARST_IMX_MASTER.zip --insecure

curl_n -o VARST_IMX_MASTER.ZIP -u "VARST_IMX_MASTER":"xohc!eid4hg8eN3h" -L sftp://relay.arrow.com/myhome/VARST_IMX_MASTER.zip --insecure

pkzipc -extract VARST_IMX_MASTER.ZIP 

 cd..
 cd bat
 call immix.bat
