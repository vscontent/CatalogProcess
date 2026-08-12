
sqlldr USERID=vscatalog/vscatalog@vscatlog CONTROL=K:\catalog\ScanSource\ctl\ScanSource.ctl LOG=K:\catalog\ScanSource\log\ScanSource.log  ERRORS=99999 readsize=10000000 silent=feedback skip=1 direct = TRUE

REM call ScanSource_EU.bat

REM sqlplus vscatalog/vscatalog@vscatlog @k:\catalog\ScanSource\sql\insert_scansource_eu.sql

REM ScanSource_lowry.bat
