sqlldr USERID=vscatalog/vscatalog@vscatlog CONTROL=k:\catalog\arrow\ctl\arrow.ctl LOG=k:\catalog\arrow\log\arrow.log readsize=1000000 silent=feedback direct = TRUE
sqlldr USERID=vscatalog/vscatalog@vscatlog CONTROL=k:\catalog\arrow\ctl\arrow_merge.ctl LOG=k:\catalog\arrow\log\arrow_merge.log readsize=1000000 silent=feedback direct = TRUE
rem sqlplus mst2/mst2@vscatlog @k:\catalog\Arrow\sql\upd_arrow_cat.sql

sqlplus vscatalog/vscatalog@vscatlog @K:\catalog\Arrow\bat\arrow.sql
