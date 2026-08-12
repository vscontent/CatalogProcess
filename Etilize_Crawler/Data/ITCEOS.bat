cd K:\Etilize_Crawler\Data\ITCEOS

curl_n -o ITCEOS.zip -L ftp://vstreetitoscsv:Vstr3etItC3@ftp.etilize.com/IT_CE_Office_Supplies/content/NorthAmerica/basic/basic_NorthAmerica_%1_oracle.zip

curl_n -o tax_NorthAmerica_%1_mysql.zip -L ftp://vstreetitoscsv:Vstr3etItC3@ftp.etilize.com//tax/NorthAmerica/tax_NorthAmerica_%1_mysql.zip
curl_n -o tax_global_%1_mysql.zip -L ftp://vstreetitoscsv:Vstr3etItC3@ftp.etilize.com//tax/global/tax_global_%1_mysql.zip
curl_n -o conquire_richcontent_full_current.zip -L ftp://vstreetitoscsv:Vstr3etItC3@ftp.etilize.com//RichContent/conquire_richcontent_full_current.zip
curl_n -o basic_global_%1_mysql.zip -L ftp://vstreetitoscsv:Vstr3etItC3@ftp.etilize.com//IT_CE_Office_Supplies/content/global/basic/basic_global_%1_mysql.zip
curl_n -o sku_NorthAmerica_%1_mysql.zip -L ftp://vstreetitoscsv:Vstr3etItC3@ftp.etilize.com//IT_CE_Office_Supplies/content/NorthAmerica/sku/sku_NorthAmerica_%1_mysql.zip
curl_n -o detail_NorthAmerica_%1_mysql.zip -L ftp://vstreetitoscsv:Vstr3etItC3@ftp.etilize.com//IT_CE_Office_Supplies/content/NorthAmerica/detail/detail_NorthAmerica_%1_mysql.zip
curl_n -o basic_NorthAmerica_%1_mysql.zip -L ftp://vstreetitoscsv:Vstr3etItC3@ftp.etilize.com//IT_CE_Office_Supplies/content/NorthAmerica/basic/basic_NorthAmerica_%1_mysql.zip

cd ..
