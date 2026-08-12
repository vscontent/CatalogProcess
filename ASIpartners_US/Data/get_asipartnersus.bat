del ASIPartnersUS_lastweek.csv
rename ASIPartnersUS.csv ASIPartnersUS_lastweek.csv
curl_n -o ASIPartnersUS.zip -L ftp://upload:paBu+9-b@ftp.varconnect.com/Master_Catalog_Files/ASIPartnersUS.zip
pkzipc -extract ASIPartnersUS.zip


cd..
cd bat
ASIpartnersus.bat
