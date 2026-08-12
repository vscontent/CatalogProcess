cd K:\Etilize_Crawler\Data\AIDC

curl_n -o AIDC.zip -L ftp://vstreethacsv:vsTR33thA@ftp.etilize.com/AIDC_POS/content/NorthAmerica/basic/basic_NorthAmerica_%1_oracle.zip

curl_n -o tax_global_%1_mysql.zip -L ftp://vstreethacsv:vsTR33thA@ftp.etilize.com/tax/global/tax_global_%1_mysql.zip
curl_n -o tax_NorthAmerica_%1_mysql.zip -L ftp://vstreethacsv:vsTR33thA@ftp.etilize.com/tax/NorthAmerica/tax_NorthAmerica_%1_mysql.zip
curl_n -o conquire_richcontent_full_current.zip -L ftp://vstreethacsv:vsTR33thA@ftp.etilize.com/RichContent/conquire_richcontent_full_current.zip
curl_n -o basic_global_%1_mysql.zip -L ftp://vstreethacsv:vsTR33thA@ftp.etilize.com/AIDC_POS/content/global/basic/basic_global_%1_mysql.zip
curl_n -o basic_NorthAmerica_%1_mysql.zip -L ftp://vstreethacsv:vsTR33thA@ftp.etilize.com/AIDC_POS/content/NorthAmerica/basic/basic_NorthAmerica_%1_mysql.zip
curl_n -o detail_NorthAmerica_%1_mysql.zip -L ftp://vstreethacsv:vsTR33thA@ftp.etilize.com/AIDC_POS/content/NorthAmerica/detail/detail_NorthAmerica_%1_mysql.zip
curl_n -o sku_NorthAmerica_%1_mysql.zip -L ftp://vstreethacsv:vsTR33thA@ftp.etilize.com/AIDC_POS/content/NorthAmerica/sku/sku_NorthAmerica_%1_mysql.zip

cd ..
