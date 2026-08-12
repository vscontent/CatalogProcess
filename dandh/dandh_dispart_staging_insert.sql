INSERT INTO distpart_staging (Distributorid,stockStatus,QuantityonHand,Refurbish,RefurbishDate,DIstributorSKU,ManufacturerPart,
UPC,PartSubCategory,ManufacturerName,Cost,RefurbishAmount,ShipCost,ShipVia,PartWeight,PartTitle,PartDescription1,PARTDESCRIPTION2,
msrp,active)
SELECT
Distributorid,stockStatus,QuantityonHand,Refurbish,RefurbishDate,DIstributorSKU,ManufacturerPart,
UPC,PartSubCategory,ManufacturerName,Cost,RefurbishAmount,ShipCost,ShipVia,PartWeight,PartTitle,
SUBSTR(PARTDESCRIPTION1, 1, 3999),SUBSTR(PARTDESCRIPTION1, 4000),
msrp,active
FROM distpart_staging_dh;

COMMIT;

EXIT;