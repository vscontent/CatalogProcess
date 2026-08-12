LOAD DATA
INFILE 'K:\catalog\ScanSource\data\master_v5_EU.txt'
TRUNCATE
INTO TABLE distpart_staging_scansource
FIELDS TERMINATED BY ',' optionally enclosed by '"' trailing nullcols
(
DISTRIBUTORID CONSTANT 76
,CustomerNumber FILLER
,DateGenerated FILLER
,Region FILLER
,MANUFACTURERNAME
,ManufacturerDivision FILLER
,MANUFACTURERPART
,MANUFACTURERID
,DISTRIBUTORSKU
,ContractPrice FILLER
,ContractPriceCurrency FILLER
,MSRP
,MSRPCurrency FILLER
,QUANTITYONHAND
,PARTTITLE CHAR(3000)
,UPC
,UNSPSC_CODE "REPLACE(:UNSPSC_CODE,'.','')"
,Serialized FILLER
,ItemStatus FILLER
,ItemStatusValidFrom FILLER
,DateAdded FILLER
,COUNTRYOFORIGIN
,PARTLENGTH
,PackagedLengthUOM FILLER
,PARTWIDTH
,PackagedWidthUOM FILLER
,PARTHEIGHT
,PackagedHeightUOM FILLER
,PARTWEIGHT
,GrossWeightUOM FILLER
,CommodityImportCode FILLER
,ProductHierarchy FILLER
,groupname
,FILLER7
,categoryname ":FILLER7||' - '||:categoryname"
,FILLER9
,SellviaEDI FILLER
,SellviaWeb FILLER
,PublishedPricingDisplay FILLER
,MaterialType FILLER
,FILLER3
,PARTDESCRIPTION3_C1 CHAR(3000)
,FILLER6
,IMAGEURL  
,FILLER8
,SpecSheetLanguage FILLER
,PARTDESCRIPTION1 CHAR(3000)
,WebDescriptionLang FILLER
,ACTIVE  CONSTANT "Y"
)

