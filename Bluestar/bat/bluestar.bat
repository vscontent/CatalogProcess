sqlldr USERID=vscatalog/vscatalog@vscatlog CONTROL=k:\catalog\bluestar\ctl\bluestar_new.ctl LOG=k:\catalog\bluestar\log\bluestar_new.log readsize=1000000 silent=feedback direct = TRUE
sqlplus vscatalog/vscatalog@vscatlog @k:\catalog\Bluestar\sql\upd_bluestarcatsubcat.sql
