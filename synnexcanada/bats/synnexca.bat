sqlldr USERID=vscatalog/vscatalog@vscatlog CONTROL=K:\catalog\synnexcanada\ctls\synnexca.ctl bad=K:\catalog\synnexcanada\log\synnexca.bad LOG=K:\catalog\synnexcanada\log\synnexca.log skip=1 silent=feedback readsize=1000000 ERRORS=2000 direct = TRUE

sqlplus vscatalog/vscatalog@vscatlog @K:\catalog\synnexcanada\synnexca_category.sql