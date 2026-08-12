UPDATE distpart_staging_scansource SET distributorsku=UPPER(TRIM(distributorsku));
COMMIT;

INSERT INTO distpart_staging
SELECT * FROM distpart_staging_scansource d
WHERE NOT EXISTS (SELECT 1 FROM distpart_staging WHERE distributorid=76 AND UPPER(TRIM(distributorsku))=d.distributorsku);
COMMIT;

EXIT;
