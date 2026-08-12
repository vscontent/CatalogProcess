sqlldr USERID=vscatalog/vscatalog@vscatlog CONTROL=K:\catalog\Accutech\ctl\accutech_stag.ctl LOG=K:\catalog\Accutech\log\accutech_stag.log readsize=1000000 silent=feedback skip=1 direct = TRUE
rem sqlplus vscatalog/vscatalog@vscatlog @K:\catalog\Accutech\data\step01-insert.sql
