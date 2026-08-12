LOAD DATA 
INFILE  'k:\catalog\AvnetIntegrated\Data\vb.txt'
append
INTO TABLE avtemp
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
,GROUPNAME "substr(:GROUPNAME,1,instr(:GROUPNAME,'>',1,2)-1)"
,CATEGORYNAME "substr(:GROUPNAME,instr(:GROUPNAME,'>',1,2)+1,length(:GROUPNAME))"
,manufacturerpart ":distributorsku"
,active constant 'Y'
)