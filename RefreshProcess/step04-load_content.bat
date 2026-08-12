set /p DUMMY= Hit ENTER only if u want to continue ...Just press Ctrl+C if u clicked by mistake ... 
del K:\catalog\RefreshProcess\Logs\step04_lastweek.log
ren K:\catalog\RefreshProcess\Logs\step04.log step04_lastweek.log
sqlplus vscatalog/vscatalog@vscatlog @K:\catalog\RefreshProcess\step04-load_content.sql > K:\catalog\RefreshProcess\Logs\step04.log
