SET DEFINE OFF;

update PRODUCT_MASTER_PROD  set categoryid = 10052,categoryname = 'Software Products',subcategoryid = 10007,subcategoryname = 'Software Licensing'
where  manufacturerid in (956,13599,4137) AND categoryid=10000000  ; 
commit;

UPDATE PRODUCT_MASTER_PROD p
SET p.categoryid = 10052,
p.categoryname = 'Software Products',
p.subcategoryid = 10007,
p.subcategoryname = 'Software Licensing'
WHERE p.categoryid = 10000000
AND (UPPER(p.title) LIKE '%LICENSE%'
or upper(TITLE) LIKE '% USER%'
or UPPER(TITLE) LIKE '%LIC%' OR UPPER(TITLE) LIKE '%YPP%'
or UPPER(TITLE)  LIKE '%CALC%' OR UPPER(TITLE) LIKE '% NU %' OR UPPER(TITLE) LIKE '%DFPP%'
OR UPPER(TITLE) LIKE '%CALL%' OR UPPER(TITLE) LIKE '%SCA%'
or UPPER(p.title)  LIKE '% SAAS%'
or UPPER(p.title)  LIKE '%SECURE %'); 
COMMIT;

update PRODUCT_MASTER_PROD  set categoryid=10041,categoryname='Computer Systems',subcategoryid=4876,subcategoryname='Notebooks'
where  categoryid=10000000 and (upper(TITLE) LIKE '%8G1I%' OR UPPER(TITLE) LIKE '%THINKPAD%' OR UPPER(TITLE) LIKE '%LEN CTO%' OR
UPPER(TITLE) LIKE '%EB%' OR UPPER(TITLE) LIKE '%PB%'
or UPPER(TITLE)  LIKE '%ZB%' OR  UPPER(TITLE) LIKE '%TGHBOOK%' OR  UPPER(TITLE) LIKE '%LAPTOP%' OR UPPER(TITLE) LIKE '%NOTEBOOK%'  )
AND UPPER(TITLE) NOT LIKE '%THINKSTATION%' AND UPPER(TITLE) NOT LIKE '%USER%' AND UPPER(TITLE) NOT LIKE '%Y%' AND UPPER(TITLE) NOT LIKE '%WORKSTATION%'
AND upper(title) NOT like '%SHEET%' AND upper(title) NOT like '%PAPER%' AND NOT upper(title) like '%OFFICE DEPO%';
COMMIT;

UPDATE PRODUCT_MASTER_PROD p SET p.categoryid = 10011, p.categoryname = 'Services & Training', p.subcategoryid = 10000,p.subcategoryname = 'Services'
WHERE p.categoryid = 10000000
AND  (UPPER(TITLE)  LIKE '%SERVICE%'
OR UPPER(TITLE) LIKE '%WRNTY%'  OR UPPER(p.title)  LIKE '%WARRANTY%' )
AND UPPER(p.title) NOT LIKE '% LIC%'
AND  UPPER(p.title) NOT LIKE '%TRACER%'; 
COMMIT;

UPDATE PRODUCT_MASTER_PROD p SET  categoryid=10153,categoryname='Printers',subcategoryid=10198,subcategoryname='Print Supplies'
WHERE p.categoryid = 10000000
AND   manufacturerid=4187; 
commit;

update PRODUCT_MASTER_PROD  set categoryid = 5193,categoryname = 'Office Equipment & Supplies',subcategoryid = 10198,subcategoryname = 'Print Supplies'
where  categoryid=10000000  AND (UPPER(TITLE) LIKE '%CONSUMABLE%' OR  UPPER(TITLE) LIKE '%THERMAL%RIBBON%');   
commit;

update PRODUCT_MASTER_PROD  set categoryid=10041,categoryname='Computer Systems',subcategoryid=4872,subcategoryname='Workstations'
where   categoryid=10000000
AND (UPPER(TITLE) LIKE '%THINKSTATION%'OR UPPER(TITLE) LIKE '%WORKSTATION%')  ;   
commit;

update PRODUCT_MASTER_PROD  set categoryid = 10368,categoryname = 'AIDC/POS',subcategoryid = 10906,subcategoryname = 'POS Kiosks'
where   categoryid=10000000  AND UPPER(TITLE) LIKE '%KIOSK%';  
commit;

update PRODUCT_MASTER_PROD  set categoryid = 10145,categoryname = 'Computer Displays',subcategoryid = 10165,subcategoryname = 'Touchscreen Monitors'
where   categoryid=10000000  AND ( UPPER(TITLE) LIKE '%TOUCH%MONITOR%' ); 
COMMIT;

update PRODUCT_MASTER_PROD  set categoryid = 10145,categoryname = 'Computer Displays',subcategoryid = 10165,subcategoryname = 'Touchscreen Monitors'
where  manufacturerid=5208 AND categoryid=10000000  AND (UPPER(TITLE) LIKE '%PULSE%' OR UPPER(TITLE) LIKE '%RAZOR%'
OR UPPER(TITLE) LIKE '%NEXUS%'); 
commit;

update PRODUCT_MASTER_PROD  set categoryid = 10145,categoryname = 'Computer Displays',subcategoryid = 10165,subcategoryname = 'Touchscreen Monitors'
where  manufacturerid=5208 AND categoryid=10000000  AND UPPER(TITLE) LIKE '%QK%PANEL%';  
commit;

update PRODUCT_MASTER_PROD  set categoryid = 10145,categoryname = 'Computer Displays',subcategoryid = 10165,subcategoryname = 'Touchscreen Monitors'
where  manufacturerid=5208 AND categoryid=10000000  AND (UPPER(TITLE) LIKE '%HORIZON%' OR UPPER(TITLE) LIKE '%TOUCH MONITOR%');
commit;

update PRODUCT_MASTER_PROD  set categoryid = 10145,categoryname = 'Computer Displays',subcategoryid = 10165,subcategoryname = 'Touchscreen Monitors'
where  manufacturerid=1865 AND categoryid=10000000  AND (UPPER(TITLE) LIKE '%DESKTOP%' OR UPPER(TITLE) LIKE '%MONITOR%');
commit;

update PRODUCT_MASTER_PROD  set categoryid = 10041,categoryname = 'Computer Systems',subcategoryid = 10025,subcategoryname = 'Tablet PCs'
where  manufacturerid=5208 AND categoryid=10000000  AND (UPPER(TITLE) LIKE '%FUSION%' OR UPPER(TITLE) LIKE '%QUEST%'
OR UPPER(TITLE) LIKE '%TABLET%');   
commit;

update PRODUCT_MASTER_PROD  set categoryid = 10041,categoryname = 'Computer Systems',subcategoryid = 10025,subcategoryname = 'Tablet PCs'
where  categoryid=10000000  AND UPPER(TITLE) LIKE '%TABLET%' ; 
commit;

UPDATE PRODUCT_MASTER_PROD p SET  categoryid = 10082,categoryname = 'Consumer Electronics',subcategoryid = 10320,subcategoryname = 'LCD TVs'
WHERE p.categoryid = 10000000
AND (UPPER(p.title)  LIKE '% TV %' OR UPPER(TITLE) LIKE '%UHD%TV%'); 
COMMIT;

update PRODUCT_MASTER_PROD  set categoryid = 10106,categoryname = 'Input Devices',subcategoryid = 5123,subcategoryname = 'Scanners'
where  manufacturerid=4375 AND categoryid=10000000  AND (UPPER(TITLE) LIKE '%SCANNER%' OR UPPER(TITLE) LIKE '%MAGELLAN%'
OR UPPER(TITLE) LIKE '%MATRIX%' );
commit;

update PRODUCT_MASTER_PROD  set categoryid=4900,categoryname='Accessories',subcategoryid=4911,subcategoryname='Scanner Accessories'
where  manufacturerid=4491 AND categoryid=10000000  AND UPPER(TITLE)  NOT LIKE '%SERVICE%'   AND (UPPER(TITLE)  LIKE '%ACCESSORY%'
OR UPPER(TITLE) LIKE '%SCANNER%') ;
commit;

update PRODUCT_MASTER_PROD  set categoryid = 10153,categoryname = 'Printers',subcategoryid = 4820,subcategoryname = 'Thermal & Label Printers'
where   categoryid=10000000  AND (UPPER(TITLE) LIKE '% PRINTER%' ) AND
UPPER(TITLE)  NOT LIKE '%ONECARE%' AND UPPER(TITLE)  NOT LIKE '%SOFTWARE%' AND UPPER(TITLE)  NOT LIKE '%CONSUMABLES%'  AND  UPPER(TITLE)  NOT LIKE '%INSTALL%' ; 
commit;

update PRODUCT_MASTER_PROD  set categoryid = 10153,categoryname = 'Printers',subcategoryid = 4820,subcategoryname = 'Thermal & Label Printers'
where  manufacturerid=953 AND categoryid=10000000  AND (UPPER(TITLE) LIKE '%PRINTER%' OR UPPER(TITLE) LIKE '%AIT%') AND
UPPER(TITLE)  NOT LIKE '%ONECARE%' AND UPPER(TITLE)  NOT LIKE '%SOFTWARE%' AND UPPER(TITLE)  NOT LIKE '%CONSUMABLES%'  AND  UPPER(TITLE)  NOT LIKE '%INSTALL%' ; 
commit;

update PRODUCT_MASTER_PROD  set categoryid = 10041,categoryname = 'Computer Systems',subcategoryid = 10273,subcategoryname = 'Barebone Systems'
where  manufacturerid=5208 AND categoryid=10000000  AND UPPER(TITLE) LIKE '%ORION%';
commit;

UPDATE PRODUCT_MASTER_PROD p SET  categoryid=10052,categoryname='Software Products',subcategoryid=5160,subcategoryname='Software'
WHERE p.categoryid = 10000000
AND   manufacturerid=3378;
COMMIT;

update PRODUCT_MASTER_PROD  set categoryid=10052,categoryname='Software Products',subcategoryid=5160,subcategoryname='Software'
where  manufacturerid=13730 AND categoryid=10000000 ;
COMMIT;

update PRODUCT_MASTER_PROD  set categoryid=10368,categoryname='AIDC/POS',subcategoryid=10801,subcategoryname='POS Terminals'
where  manufacturerid=7257 AND categoryid=10000000 ;
COMMIT;

update PRODUCT_MASTER_PROD  set categoryid=4900,categoryname='Accessories',subcategoryid=4911,subcategoryname='Scanner Accessories'
where  manufacturerid=4375 AND categoryid=10000000 ;
COMMIT;

UPDATE PRODUCT_MASTER_PROD p SET p.categoryid = 10368, p.categoryname = 'AIDC/POS', p.subcategoryid = 10903,p.subcategoryname = 'POS Solution & Bundles'
WHERE p.categoryid = 10000000
AND   manufacturerid=875
AND UPPER(p.title) NOT LIKE '%WARRANTY%'
AND  UPPER(p.title) LIKE '%TOSHIBA GCS%';
COMMIT;

UPDATE PRODUCT_MASTER_PROD p SET  categoryid = 4900,categoryname = 'Accessories',subcategoryid = 10253,subcategoryname = 'Straps'
WHERE p.categoryid = 10000000
AND (UPPER(p.title)  LIKE '% WATCH %'  or UPPER(p.title)  LIKE '% RING %' OR UPPER(p.title)  LIKE '% SMARTWATCH%' );
COMMIT;

UPDATE PRODUCT_MASTER_PROD p SET  categoryid = 10001,categoryname = 'Electronic Components',subcategoryid = 4895,subcategoryname = 'Motherboards'
WHERE p.categoryid = 10000000
AND   manufacturerid=81
AND (UPPER(p.title)  LIKE '%PRIME %'  or UPPER(p.title)  LIKE '%PRO%'  or UPPER(p.title)  LIKE '%MOTHERBOARD%'
or UPPER(p.title)  LIKE '%M.2%' or UPPER(p.title)  LIKE '%ROG%');
COMMIT;

update PRODUCT_MASTER_PROD  set categoryid = 4900,categoryname = 'Accessories',subcategoryid = 4974,subcategoryname = 'Mounting Kits'
where  manufacturerid=7379 AND categoryid=10000000  AND UPPER(TITLE) LIKE '%MOUNT%';  
commit;

UPDATE PRODUCT_MASTER_PROD p SET  categoryid=5233,categoryname='Telecommunication',subcategoryid=5243,subcategoryname='Cellular Phones'
WHERE p.categoryid = 10000000
AND   manufacturerid=67
AND EXISTS (
SELECT 1
FROM DIST_PRODUCT d
WHERE d.partid = p.partid
AND d.distributorid IN (90, 51, 21, 61)
);
COMMIT;

update product_master_prod
set CATEGORYID=4900,CATEGORYNAME='Accessories',SUBCATEGORYID=10435,SUBCATEGORYNAME='Holders & Clips'
where manufacturerid=7304
and categoryid=5193 and subcategoryid=10533; 
commit;    

update product_master_prod
set CATEGORYID=4900,CATEGORYNAME='Accessories',SUBCATEGORYID=4916,SUBCATEGORYNAME='Mobile & Phone Accessories'
where manufacturerid=7304
and categoryid=5132 and subcategoryid=10442; 
commit;   

update PRODUCT_MASTER_PROD set   categoryid=10011,categoryname='Services & Training',subcategoryid=10000,subcategoryname='Services'
where  manufacturerpart in  ('SMSE-97001YRSR', 'STG27000S')
and manufacturerid=7304 and  categoryid=10000000;  
commit; 

update PRODUCT_MASTER_PROD set categoryid=4900,categoryname='Accessories',subcategoryid=5192,subcategoryname='Rack Equipment'
where manufacturerpart in ('RM-CI-T23', 'RM-CI-T24', 'AC-BP3-CBL', 'RM-CI-T23MC','AC-BP3-BLK')
and manufacturerid=10863;
COMMIT;

UPDATE PRODUCT_MASTER_PROD SET  categoryid=5233,categoryname='Telecommunication'  , subcategoryid=5152 ,subcategoryname='Video & Web Conference Equipment'
WHERE manufacturerpart= 'NEATBOARD-SE'  AND MANUFACTURERID=5571 ;
COMMIT;

update product_master_prod  set categoryid=10011,categoryname='Services & Training',subcategoryid=10000,subcategoryname='Services'
where  MANUFACTURERPART IN ('PULSE-PRO- BOARD3' ,'PULSE-PRO-BOARD1-NFR') AND MANUFACTURERID=5571;
COMMIT;

UPDATE PRODUCT_MASTER_PROD SET  categoryid=5233,categoryname='Telecommunication'  , subcategoryid=5152 ,subcategoryname='Video & Web Conference Equipment'
WHERE CATEGORYID=10000000 AND MANUFACTURERID=5571 ;
commit;

UPDATE PRODUCT_MASTER_PROD SET  categoryid=5233,categoryname='Telecommunication'  , subcategoryid=5152 ,subcategoryname='Video & Web Conference Equipment'
WHERE CATEGORYID=10145 AND MANUFACTURERID=5571 ;
COMMIT;

UPDATE PRODUCT_MASTER_PROD SET  categoryid=5233,categoryname='Telecommunication'  , subcategoryid=5152 ,subcategoryname='Video & Web Conference Equipment'
WHERE CATEGORYID=10041 AND MANUFACTURERID=5571 ;
COMMIT;

UPDATE PRODUCT_MASTER_PROD SET  categoryid=5233,categoryname='Telecommunication'  , subcategoryid=5152 ,subcategoryname='Video & Web Conference Equipment'
WHERE CATEGORYID=10082 AND MANUFACTURERID=5571 ;
COMMIT; 

update PRODUCT_MASTER_PROD  set categoryid = 4900, categoryname = 'Accessories' ,subcategoryid = 10920, subcategoryname = 'Keyboard & Keypad Keyswitches'
where  MANUFACTURERPART='8XB-00162' AND MANUFACTURERID=538;
commit;

update PRODUCT_MASTER_PROD  set categoryid=10011,categoryname='Services & Training',subcategoryid=10000,subcategoryname='Services'
where  MANUFACTURERPART IN ('HM1B6E','HM1K4E') AND MANUFACTURERID=372;
COMMIT;  

update PRODUCT_MASTER_PROD  set categoryid=10041,categoryname='Computer Systems',subcategoryid=4871,subcategoryname='Desktop Computers'
where  MANUFACTURERPART IN ('IPCG24-1609704') AND MANUFACTURERID=1527;
COMMIT;  

UPDATE PRODUCT_MASTER_PROD p SET  categoryid=10011,categoryname='Services & Training',subcategoryid=10000,subcategoryname='Services'
WHERE p.categoryid = 10000000
AND   manufacturerid=4339  AND upper (title) like '%FORTINET%'
AND EXISTS (
SELECT 1
FROM DIST_PRODUCT d
WHERE d.partid = p.partid
AND d.distributorid IN ( 51));
COMMIT;

UPDATE PRODUCT_MASTER_PROD SET SUBCATEGORYID= 10307 ,SUBCATEGORYNAME='Pen/Pencil Refills'
WHERE SUBCATEGORYID= 10267 AND SUBCATEGORYNAME='Cooling Fan Guards' AND CATEGORYID=4900 AND UPPER(TITLE) NOT  LIKE '%FAN%' 
AND  UPPER(TITLE) NOT LIKE '%COOLER%';
COMMIT;

UPDATE PRODUCT_MASTER_PROD p SET  categoryid = 5193,categoryname = 'Office Equipment & Supplies',subcategoryid = 10198,subcategoryname = 'Print Supplies'
WHERE p.categoryid = 10000000
AND   manufacturerid=875  AND UPPER(TITLE) LIKE '%TOSHIBA%RIBBON%' AND UPPER(TITLE)  NOT LIKE '%HARDWARE%';
COMMIT;

UPDATE PRODUCT_MASTER_PROD p SET  categoryid = 10011, categoryname = 'Services & Training', subcategoryid = 10000, subcategoryname = 'Services'
WHERE p.categoryid = 10000000
AND   manufacturerid=875  AND UPPER(TITLE) LIKE '%CAREFLEX%' OR UPPER(TITLE)   LIKE '%CANADAFLEX%';
COMMIT;


SET DEFINE ON;

EXIT;