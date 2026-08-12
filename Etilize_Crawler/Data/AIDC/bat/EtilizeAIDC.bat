k:
cd K:\Etilize_Crawler\Data\AIDC\bat
sqlldr USERID=vscatalog/vscatalog@vscatlog CONTROL=K:\Etilize_Crawler\Data\AIDC\ctl\EtilizeAIDC.ctl LOG=K:\Etilize_Crawler\Data\AIDC\bat\EtilizeAIDC.log readsize=10000000 silent=feedback errors=100000000 direct = TRUE
