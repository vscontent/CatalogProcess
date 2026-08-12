sqlldr USERID=vscatalog/vscatalog@vscatlog CONTROL=K:\catalog\SPRichards\ctl\Sprichards.ctl LOG=K:\catalog\SPRichards\logs\Sprichards.log readsize=10000000 silent=feedback direct = TRUE
sqlplus vscatalog/vscatalog@vscatlog @K:\catalog\SPRichards\bat\updsp_part.sql
