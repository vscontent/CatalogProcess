sqlldr USERID=vscatalog/vscatalog@vscatlog CONTROL=K:\catalog\Essendant\ctl\Essendant.ctl ERRORS=99999 LOG=K:\catalog\Essendant\log\Essendant.log readsize=1000000 silent=feedback skip=1 direct = TRUE
sqlplus vscatalog/vscatalog@vscatlog @k:\catalog\Essendant\sql\EssendantMfrUpdate.sql

