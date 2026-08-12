LOAD DATA 
INFILE  'k:\catalog\AvnetIntegrated\Data\avnet.txt'
append
INTO TABLE distpart_staging
FIELDS TERMINATED BY '\t'  trailing nullcols
(
DistributorID constant 112
,DIstributorSKU 
,PARTTITLE
,X Filler
,ManufacturerName
,MSRP "nvl(:MSRP,0)"
,Cost "nvl(:Cost,0)"
,UOM 
,Currency 
,QuantityOnHand "nvl(trim(replace(translate(trim(replace(replace(:QUANTITYONHAND,'lbs',''),'lb','')),'ABCDEFGHIJKLMNOPQRSTUVWXYZn/a/','*'),'*','')),0)"
,shipweight "nvl(:shipweight,0)"
,WeightUOM filler char(10)
,filler1
,GROUPNAME "substr(:GROUPNAME,1,instr(:GROUPNAME,'>',1,2)-1)"
,CATEGORYNAME "substr(:GROUPNAME,instr(:GROUPNAME,'>',1,2)+1,length(:GROUPNAME))"
,manufacturerpart ":distributorsku"
,active constant 'Y'
)