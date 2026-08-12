set /p DUMMY= Hit ENTER only if u want to continue ...Just press Ctrl+C if u clicked by mistake ... 
del K:\catalog\RefreshProcess\Logs\step06_lastweek.log
ren K:\catalog\RefreshProcess\Logs\step06.log step06_lastweek.log
sqlplus vscatalog/vscatalog@vscatlog @K:\catalog\RefreshProcess\step06_exportfiles.sql > K:\catalog\RefreshProcess\Logs\step06.log