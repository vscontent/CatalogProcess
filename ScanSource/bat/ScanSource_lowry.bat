
sqlldr USERID=vscatalog/vscatalog@vscatlog CONTROL=K:\catalog\ScanSource\ctl\ScanSourceLowry.ctl LOG=K:\catalog\ScanSource\log\ScanSourceLowry.log  ERRORS=99999 readsize=10000000 silent=feedback skip=1 direct = TRUE

REM sleep 10

REM sqlplus vscatalog/vscatalog@vscatlog @K:\catalog\ScanSource\sql\Lowry_scansource_Delta.sql



