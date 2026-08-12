update arlington_part set MANUFACTURERPART= replace (MANUFACTURERPART,'"',''),
ARLI_SKU= replace (ARLI_SKU,'"',''),
SUBCATEGORY= replace (SUBCATEGORY,'"',''),
MANUFACTURERNAME= replace (MANUFACTURERNAME,'"',''),
PARTDESC1= replace (PARTDESC1,'"',''),
PARTDESC2= replace (PARTDESC2,'"',''),
UPC= replace (UPC,'"',''),
UNITOFM= replace (UNITOFM,'"','');
commit;
