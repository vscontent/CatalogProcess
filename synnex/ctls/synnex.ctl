LOAD DATA 
INFILE 'K:\catalog\synnex\data\synnex_all.txt' 
APPEND
INTO TABLE distpart_staging 
FIELDS TERMINATED BY '~'
optionally enclosed by '"' 
TRAILING NULLCOLS
(
DISTRIBUTORID constant 15,
Trading_Partner_Code FILLER,
FILLER1,
MANUFACTURERPART "trim(UPPER(:MANUFACTURERPART))",
FILLER2,
DISTRIBUTORSKU "trim(:DISTRIBUTORSKU)",
stockStatus,
PARTTITLE "trim(:PARTTITLE||:PartDescription2||:PartDescription3)",
MANUFACTURERNAME "trim(:MANUFACTURERNAME)",
FILLER3,
QuantityonHand,
FILLER4,
FILLER5,
Contract_Price FILLER,
MSRP,
QUANTITY1,
QUANTITY2,
ReturnAllowed,
QUANTITY3,
Parcel_Shippable  FILLER,
QUANTITY4,
Cost,
QUANTITY5,
SubCategoryName,
QUANTITY6,
DistCategoryCode,
QUANTITY7,
Filler6,
ShipWeight,
SERIAL_FLAG,
QUANTITY8,
QUANTITY9,
countryoforigin  "SUBSTR(:countryoforigin,1,20)",
SYNNEX_HC_Price FILLER,
UPC,
UNSPSC_Code,
Filler8,
EnteredOn  Filler,
SKU_ATTRIBUTES FILLER,
Filler10,
ABC_Code FILLER,
Kit_Stand_Alone_Flag FILLER,
State_GOV_Price FILLER,
Federal_GOV_Price FILLER,
EDUcational_Price FILLER,
taa,
GSAPrice,
PromotionFlag,
PromotionComments,
PromotionExpirationDate FILLER,
PartDescription1,
PartDescription2,
PartDescription3,
PartLength,
PartWidth,
PartHeight,
QUANTITY10,
GSA_NTE_Price FILLER,
Platform_Type FILLER,
PartDescription1_C1,
Filler9,
QUANTITY11,
QUANTITY12,
QUANTITY13,
QUANTITY14,
Replacement_Sku FILLER,
MinOrderQuantity,
Purchasing_Requirements FILLER,
COMPLIANCE_INFO PRESERVE BLANKS,
QUANTITY15,
MFG_Drop_Ship_Warehouse_QTY  FILLER,
active "CASE WHEN ' '||REPLACE(upper(:Parttitle),',',' ')||' ' LIKE '% NO LONGER AVAILABLE %' OR  ' '||REPLACE(upper(:Parttitle),',',' ')||' ' LIKE '% EOL %' OR ' '||REPLACE(upper(:Parttitle),',',' ')||' ' LIKE '% DISCONTINUED %'THEN 'N' ELSE 'Y' END"
)















