LOAD DATA
INFILE 'K:\catalog\ADIGlobal\data\adiglobal.csv'
APPEND
INTO TABLE distpart_staging
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
trailing nullcols
(
DISTRIBUTORID CONSTANT 113
,"_CUSTNBR"   filler
,"ORD TYP"    filler
,"CREATE DT"  filler
,"EFF DT"     filler
,"REC TYPE"   filler
,SEQ        filler
,F1         filler
,distributorsku
,upc "TRIM(REPLACE(REPLACE(:upc,'=',''),'\"',''))"
,F2         filler
,F3         filler
,parttitle
,cost
,uom
,F4         filler
,F5         filler
,F6         filler
,F7         filler
,"VND NBR"    filler
,manufacturerpart
,F8         filler
,manufacturername
,F9         filler
,F10        filler
,F11        filler
,DISTCATEGORYCODE
,ACTIVE CONSTANT 'Y'
)