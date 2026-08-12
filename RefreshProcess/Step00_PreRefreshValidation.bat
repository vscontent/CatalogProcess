set /p DUMMY= Hit ENTER only if u want to continue ...Just press Ctrl+C if u clicked by mistake ... 


k:
del K:\catalog\RefreshProcess\Logs\step00_lastweek.log
ren K:\catalog\RefreshProcess\Logs\step00.log step00_lastweek.log
sqlplus vscatalog/vscatalog@vscatlog @K:\catalog\RefreshProcess\Step00-prerefreshsteps.sql > K:\catalog\RefreshProcess\Logs\step00.log