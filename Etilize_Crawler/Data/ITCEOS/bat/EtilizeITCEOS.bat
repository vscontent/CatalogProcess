k:
cd K:\Etilize_Crawler\Data\ITCEOS\bat
sqlldr USERID=vscatalog/vscatalog@vscatlog CONTROL=K:\Etilize_Crawler\Data\ITCEOS\ctl\EtilizeITCEOS.ctl LOG=K:\Etilize_Crawler\Data\ITCEOS\bat\EtilizeITCEOS.log readsize=10000000 silent=feedback errors=100000000 direct = TRUE
