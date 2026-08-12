set /p DUMMY= Hit ENTER only if u want to continue ...Just press Ctrl+C if u clicked by mistake ... 
del K:\catalog\RefreshProcess\Logs\step05_lastweek.log
ren K:\catalog\RefreshProcess\Logs\step05.log step05_lastweek.log
sqlplus vscatalog/vscatalog@vscatlog @K:\catalog\RefreshProcess\step05-exceptions.sql > K:\catalog\RefreshProcess\Logs\step05.log

sqlplus vscatalog/vscatalog@vscatlog @K:\catalog\RefreshProcess\misc_cat_update.sql >> K:\catalog\RefreshProcess\Logs\step05.log
