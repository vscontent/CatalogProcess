k:


cd K:\catalog\BandH\data
call get_BandH.bat

cd K:\catalog\ncc\data
call get_Ncc.bat

cd K:\catalog\Liberty\data
call get_Liberty.bat

cd K:\catalog\SPRichardscanada\data
call get_sprcanada.bat

cd K:\catalog\Royalimaging\data
call get_Royalimaging.bat

cd K:\catalog\Clover\data
call get_clover.bat


sqlplus vscatalog/vscatalog@vscatlog @K:\catalog\ZZ_Schedule_files\DistPartStag_indexes.sql