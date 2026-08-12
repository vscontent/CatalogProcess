insert into  accutech_part
select MANUFACTURER_NAME,MFGPART,sku,DESCRIPTION,MSRP,BASE_UNIT_OF_MEASURE,MINIMUM_ORDER_QUANTITY,ITEM_GROUP_CODE,
'','',UPC_CODE,PRICE from accutech_staging where not exists
(select 1 from accutech_part where  sku=accutechitemno);

commit;

delete from accutech_part where not exists
(select 1 from accutech_staging where  sku=accutechitemno);
commit;

quit;