sqlldr USERID=vscatalog/vscatalog@vscatlog CONTROL=K:\catalog\eReplacements\ctl\ereplace.ctl LOG=K:\catalog\eReplacements\log\ereplace.log  ERRORS=99999 readsize=10000000 silent=feedback skip=1 direct = TRUE

sqlplus vscatalog/vscatalog@vscatlog @K:\catalog\eReplacements\sql\insert.sql
