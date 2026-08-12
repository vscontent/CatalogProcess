
declare
x varchar2(100);
y varchar2(100);
begin
x:='Services '||'&'||' Training';

UPDATE arrow_part
set
PARTGROUPCODE=10011,
CATEGORY=x, 
PARTCATEGORYCODE=10000,
SUBCATEGORY='Services'
where (PRODUCTLINECODE in('PLK3','PLR8','PL8S','PL72','PL6W','PL06','PL7G','PLJN','PLEF','SYSTEM X-SERVICEPAC','PLTH','PLR4','PLUW'))
or ( description like '%Warranty%')
or ( PRODUCTLINECODE='PLMG')
or (PRODUCTLINECODE='PLR7');

UPDATE arrow_part
set
PARTGROUPCODE=10041,
CATEGORY='Computer Systems', 
PARTCATEGORYCODE=4871,
SUBCATEGORY='Desktop Computers'
where 
(PRODUCTLINECODE ='PLUS' and description like '%PC%') or (PRODUCTLINECODE ='PL7F' and description like '%PC%');


UPDATE arrow_part
set
PARTGROUPCODE=10041,
CATEGORY='Computer Systems', 
PARTCATEGORYCODE=4872,
SUBCATEGORY='Workstations'
where 
PRODUCTLINECODE ='PL5X' and description like '%WS%';


UPDATE arrow_part
set
PARTGROUPCODE=10052,
CATEGORY='Software Products', 
PARTCATEGORYCODE=10007,
SUBCATEGORY='Software Licensing'
WHERE
(PRODUCTLINECODE='PLHA'  and (description  like '%lic%' or  description  like '%LIC%' or  description  like '%Lic%'))
or
(PRODUCTLINECODE='PL87');

UPDATE arrow_part
set
PARTGROUPCODE=10052,
CATEGORY='Software Products', 
PARTCATEGORYCODE=5160,
SUBCATEGORY='Software'
where PRODUCTLINECODE in('PLTE','PL3Z','PLEX','SYSTEM X-SOFTWARE');

UPDATE arrow_part
set
PARTGROUPCODE=10041,
CATEGORY='Computer Systems', 
PARTCATEGORYCODE=4876,
SUBCATEGORY='Notebooks'
where (PRODUCTLINECODE='PLAN' and DESCRIPTION like '%PC%') 
or (PRODUCTLINECODE='PLTA' and description like '%PC%')
or (PRODUCTLINECODE='PL6U' and CATEGORY is null  and description like '%PC%');

x:='Network '||'&'||' Communication';
y:='Switches '||'&'||' Bridges';

UPDATE arrow_part
set
PARTGROUPCODE=10040,
CATEGORY=x, 
PARTCATEGORYCODE=4799,
SUBCATEGORY=y
where PRODUCTLINECODE='PL6H';

UPDATE arrow_part
set
PARTGROUPCODE=10041,
CATEGORY='Computer Systems', 
PARTCATEGORYCODE=4873,
SUBCATEGORY='Entry-level Servers'
where PRODUCTLINECODE='PLSY'
or (PRODUCTLINECODE='PLLA' and (description like '%Svr%' or description like '%Server%'));

UPDATE arrow_part
set
PARTGROUPCODE=4900,
CATEGORY='Accessories', 
PARTCATEGORYCODE=5153,
SUBCATEGORY='Connector Cables'
where DESCRIPTION like '%Cable%';

x:='Network '||'&'||' Communication';
UPDATE arrow_part
set
PARTGROUPCODE=10040,
CATEGORY=x, 
PARTCATEGORYCODE=4817,
SUBCATEGORY='Transceivers/Media Converters'
where DESCRIPTION like '%Transceiver%';

UPDATE arrow_part
set
PARTGROUPCODE=10052,
CATEGORY='Software Products', 
PARTCATEGORYCODE=10007,
SUBCATEGORY='Software Licensing'
WHERE (PRODUCTLINECODE='PLJ3') or (description like '%LTU'  and CATEGORY is null);


UPDATE arrow_part
set
PARTGROUPCODE=10001,
CATEGORY='Electronic Components', 
PARTCATEGORYCODE=5180,
SUBCATEGORY='Microprocessors'
where  (PRODUCTLINECODE='PLLA' and CATEGORY is null  and description  like '%Kit%')
or (PRODUCTLINECODE='PLMV' and CATEGORY is null  and description  like '%Kit%')
or (PRODUCTLINECODE='PLTN' and CATEGORY is null and description like '%Kit%')
or (description  like '%Processor%' and CATEGORY is null);

UPDATE arrow_part
set
PARTGROUPCODE=10061,
CATEGORY='Storage Components', 
PARTCATEGORYCODE=4839,
SUBCATEGORY='Hard Drives'
where   description like '%HDD' or description like '%Hard Drive%'    and CATEGORY is null;

UPDATE arrow_part
set
PARTGROUPCODE=10061,
CATEGORY='Storage Components', 
PARTCATEGORYCODE=10928,
SUBCATEGORY='Solid State Drives'
where   description like '%Solid State Drive%' or description like '%SSD%'  and CATEGORY is null;

UPDATE arrow_part
set
PARTGROUPCODE=10001,
CATEGORY='Electronic Components', 
PARTCATEGORYCODE=5181,
SUBCATEGORY='RAM Modules'
where (description like '%GB%Memory%'  and CATEGORY is null)
or (description like '%DDR%'  and CATEGORY is null);

UPDATE arrow_part
set
PARTGROUPCODE=10052,
CATEGORY='Software Products', 
PARTCATEGORYCODE=10116,
SUBCATEGORY='Operating Systems'
where PRODUCTLINECODE='PLAN' and (description   like '%O/S%' or description   like '%OSDVD%')
and CATEGORY is null;

x:='Keyboards '||'&'||' Keypads';

UPDATE arrow_part
set
PARTGROUPCODE=10106,
CATEGORY='Input Devices', 
PARTCATEGORYCODE=5120,
SUBCATEGORY='x'
where   description like '%Keyboard%'  and CATEGORY is null;


UPDATE arrow_part
set
PARTGROUPCODE=10041,
CATEGORY='Computer Systems', 
PARTCATEGORYCODE=4830,
SUBCATEGORY='Terminals/Thin Clients'
where PRODUCTLINECODE='PL2C' and CATEGORY is null and DESCRIPTION not like '%TC%';

commit;
end;
/

exit;
