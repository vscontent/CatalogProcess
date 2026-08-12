set /p DUMMY= Hit ENTER only if u want to continue ...Just press Ctrl+C if u clicked by mistake ... 

cd K:\Etilize_Crawler\Data\AIDC
pkzipc -extract -overwrite basic_NorthAmerica_%1_mysql.zip NorthAmerica_B_product.csv
del EtilizeAIDC.csv
cut -d "," -f 2,4 NorthAmerica_B_product.csv > EtilizeAIDC.csv 

cd K:\Etilize_Crawler\Data\ITCEOS
pkzipc -extract -overwrite basic_NorthAmerica_%2_mysql.zip NorthAmerica_B_product.csv 
del EtilizeITCEOS.csv
cut -d "," -f 2,4 NorthAmerica_B_product.csv > EtilizeITCEOS.csv


sqlplus vscatalog/vscatalog@vscatlog @K:\Etilize_Crawler\Data\dropindx.sql


cd K:\Etilize_Crawler\Data\ITCEOS\bat
EtilizeITCEOS.bat

cd K:\Etilize_Crawler\Data\AIDC\bat
EtilizeAIDC.bat


rem sqlplus vscatalog/vscatalog@vscatlog @K:\Etilize_Crawler\Data\crawlindex.sql


rem cd K:\Etilize_Crawler
rem VSCrawler.exe

