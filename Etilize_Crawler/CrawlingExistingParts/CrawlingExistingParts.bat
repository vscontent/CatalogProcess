K:
cd K:\Etilize_Crawler\CrawlingExistingParts

sqlplus vscatalog/vscatalog@vscatlog @K:\Etilize_Crawler\CrawlingExistingParts\DataPrepareForCrawl.sql >> K:\Etilize_Crawler\CrawlingExistingParts\log.log

K:\Etilize_Crawler\VSCrawler.exe   >> K:\Etilize_Crawler\CrawlingExistingParts\log.log
