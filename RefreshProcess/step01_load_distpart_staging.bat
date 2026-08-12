set /p DUMMY= Hit ENTER only if u want to continue ...Just press Ctrl+C if u clicked by mistake ...

del K:\catalog\RefreshProcess\Logs\step01_lastweek.log
ren K:\catalog\RefreshProcess\Logs\step01.log step01_lastweek.log

sqlplus vscatalog/vscatalog@vscatlog @K:\catalog\RefreshProcess\Step01_Truncate_distpart.sql  > K:\catalog\RefreshProcess\Logs\step01.log

sleep 5

cd K:\catalog\Essendant\data 
call get_essendant.bat

sleep 5

cd K:\catalog\Accutech\data 
call get_accutech.bat

sleep 5

cd K:\catalog\Arbitech\Data
call get_arbitech.bat

sleep 10

cd K:\catalog\Arrow\Data 
call get_arrow.bat 

sleep 5

cd K:\catalog\immix\Data
call get_immix.bat

sleep 10

cd K:\catalog\ASIpartners\Data
call get_asipartners.bat

sleep 10

cd K:\catalog\Avnet\Data
call get_avnet.bat 

sleep 5

cd K:\catalog\AvnetIntegrated\Data
call get_avneti.bat

sleep 10

cd K:\catalog\BlackBox\Data
call get_blackbox.bat

sleep 15

cd K:\catalog\Bluestar\Data
call get_bluestar.bat

sleep 5

cd K:\catalog\B2XGlobal\data
call get_B2XGlobal.bat

sleep 10

cd K:\catalog\dandh\data
call get_dandh.bat

sleep 5

cd K:\catalog\DandhCanada\data
call get_dandhca.bat

sleep 10

cd K:\catalog\ingram\data
call get_ingram.bat

sleep 10

cd K:\catalog\ingramcanada\data
call get_ingramca.bat

sleep 5

cd K:\catalog\IngramMicroCloud\data
call get_ingramcloud.bat

sleep 5

cd K:\catalog\Lifeboat\Data
call get_Lifeboat.bat

sleep 5

cd K:\catalog\PrinterEssentials\Data
call getprinteress.bat

sleep 10

cd K:\catalog\SuppliesNetwork\data
call get_suppliesnetwork.bat

sleep 10

cd K:\catalog\synnex\data
call get_synnex.bat

sleep 15

cd K:\catalog\synnexcanada\data
call get_synnexca.bat

sleep 5

cd K:\catalog\SPRichards\data
call get_sprichards.bat

sleep 10

cd K:\catalog\ASIpartners_US\Data
call get_asipartnersus.bat

sleep 5

cd K:\catalog\TeleDynamics\data
call get_teledynamics.bat

sleep 15

REM Digitek IS NOW  Arlington
cd K:\catalog\Digitek\data
call get_digitek.bat

sleep 5

cd K:\catalog\Interwork\data
call get_Interwork.bat

sleep 10

cd K:\catalog\eReplacements\data
call get_ereplacement.bat

sleep 5


cd K:\catalog\Nectron\data
call get_Nectron.bat

sleep 10

cd K:\catalog\Scansource\Data
call get_Scansource.bat

sleep 5


cd K:\catalog\AsterGraphics\data
call get_Aster.bat

sleep 5

cd K:\catalog\ACMTechnologies\data
call get_ACM.bat

sleep 10

cd K:\catalog\BandH\data
call get_BandH.bat

sleep 5


cd K:\catalog\Liberty\data
call get_Liberty.bat

sleep 10


cd K:\catalog\Clover\data
call get_clover.bat

sleep 5

cd K:\catalog\ITC\data
call get_itc.bat

sleep 10


cd K:\catalog\MALabs\data
call get_MAlabs.bat

sleep 5

cd K:\catalog\ADIGlobal\data
call get_ADIGlobal.bat

sleep 10

cd K:\catalog\Waxie\Data 
call get_waxie.bat 

sleep 5

cd K:\catalog\TelQuest\Data 
call get_telquest.bat 

sleep 5

cd K:\catalog\Staples\Data 
call get_staples.bat 

sleep 5

cd K:\catalog\Electrified\data
call get_Electrified.bat

sleep 10

cd K:\Catalog\OfficeDepot\data
call get_OfficeDepot.bat

sleep 5

cd K:\Catalog\ORS\data
call get_ORS.bat

sleep 10

cd K:\Catalog\AbDistributing\data
call get_AbDistributing.bat

sleep 10

cd K:\Catalog\Jenne\data
call get_jenne.bat

cd K:\catalog\RefreshProcess
sqlplus vscatalog/vscatalog@vscatlog @K:\catalog\RefreshProcess\Step01_createindex_distpart.sql >> K:\catalog\RefreshProcess\Logs\step01.log

sqlplus vscatalog/vscatalog@vscatlog @K:\catalog\RefreshProcess\staples_ors.sql >> K:\catalog\RefreshProcess\Logs\step01.log

sqlplus vscatalog/vscatalog@vscatlog @K:\catalog\RefreshProcess\Step01_countcheck.sql  >> K:\catalog\RefreshProcess\Logs\step01.log


REM ============  Discontinued distis
REM y* cd K:\catalog\SPRichardscanada\data
REM y* call get_sprcanada.bat

REM y* cd K:\catalog\CiscoDirect\data
REM y* call get_CiscoDirect.bat


REM cd K:\catalog\Arlington\Data 
REM call get_arlington.bat 

REM Discontinued FROM 19JUNE 2025
REM cd K:\catalog\SuppliesWholesaler\data
REM call get_SuppliesWholesaler.bat

REM ==========  added 08/23 Discontinued distis

REM cd K:\catalog\CompaqD\data
REM call get_compaqd.bat 


REM cd K:\catalog\InfoX\data
REM call get_Infox.bat


REM cd K:\catalog\Royalimaging\data
REM call get_Royalimaging.bat


REM cd K:\catalog\TechdataCanada\Data2
REM call get_techdataCA.bat


REM cd K:\catalog\techdata\data
REM call get_techdata.bat


REM cd K:\catalog\Securematics\Data
REM call get_Securematics.bat


REM cd K:\catalog\ncc\data
REM call get_Ncc.bat


REM cd K:\catalog\MSDistribution\data
REM call get_MSDistribution.bat

REM ==========  04/04/2024 Discontinued distis

REM cd K:\catalog\United\Data
REM call get_united.bat

REM -----12/12/2025

REM cd K:\catalog\Comstor\data
REM call get_comstor.bat






