set /p DUMMY= Hit ENTER only if u want to continue ...Just press Ctrl+C if u clicked by mistake ... 
del K:\catalog\RefreshProcess\Logs\step03_lastweek.log
ren K:\catalog\RefreshProcess\Logs\step03.log step03_lastweek.log
sqlplus vscatalog/vscatalog@vscatlog @K:\catalog\RefreshProcess\step03_load_product_master.sql >> K:\catalog\RefreshProcess\Logs\step03.log
