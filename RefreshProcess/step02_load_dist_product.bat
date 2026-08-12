set /p DUMMY= Hit ENTER only if u want to continue ...Just press Ctrl+C if u clicked by mistake ... 

del K:\catalog\RefreshProcess\Logs\step02_lastweek.log
ren K:\catalog\RefreshProcess\Logs\step02.log step02_lastweek.log
sqlplus vscatalog/vscatalog@vscatlog @K:\catalog\RefreshProcess\step02_cleanup_load_dist_product.sql > K:\catalog\RefreshProcess\Logs\step02.log
sqlplus vscatalog/vscatalog@vscatlog @K:\catalog\RefreshProcess\step02_update_usagegroup.sql >> K:\catalog\RefreshProcess\Logs\step02.log

sqlplus vscatalog/vscatalog@vscatlog @K:\catalog\RefreshProcess\step02_load_mfrmapsugg.sql>> K:\catalog\RefreshProcess\Logs\step02.log
