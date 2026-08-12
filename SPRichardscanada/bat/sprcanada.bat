sqlldr USERID=vscatalog/vscatalog@vscatlog CONTROL=K:\catalog\SPRichardscanada\ctl\sprcanada.ctl LOG=K:\catalog\SPRichardscanada\logs\sprcanada.log readsize=10000000 silent=feedback direct = TRUE
rem sqlplus vscatalog/vscatalog@vscatlog @K:\catalog\SPRichards\bat\updsp_part.sql
