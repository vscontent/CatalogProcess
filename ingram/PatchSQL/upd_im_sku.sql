declare 
CURSOR dp IS
	SELECT	manufacturerpart, manufacturerid, distributorid, distributorsku,
		streetprice, msrp, partgroup, partcategory, partgroup01, partcategory01,
		partdescription, usagegroup, usageflag, rowid
	FROM	distpart
	WHERE	partid IS NULL
	AND	usageflag in ('ALL', 'VAR')
	and 	distributorid  = 2
	ORDER BY manufacturerid,
		manufacturerpart,
		usagegroup,
		usageflag,
		distributorid,
		distributorsku;

l_manufacturerid	distpart.manufacturerid%TYPE;
l_manufacturerpart	distpart.manufacturerpart%TYPE;
l_usagegroup		distpart.usagegroup%TYPE;
l_usageflag		distpart.usageflag%TYPE;

CURSOR np IS
	SELECT	manufacturerpart, manufacturerid, manufactureralias, partid, partgroup,
		partcategory, partdescription,
		techdatasku, ingramsku, meriselsku, pinacorsku, synnexsku, dandhsku, compaqdsku,
		msrp, manufacturersku, isprocessed, usagegroup, usageflag, rowid
	FROM	part
	WHERE	manufacturerid = l_manufacturerid
	AND	manufacturerpart = l_manufacturerpart
	AND	(usagegroup = l_usagegroup or usagegroup is null)
	AND	(usageflag = l_usageflag or usageflag is null)
	ORDER BY manufacturerid,
		manufacturerpart,
		usagegroup,
		usageflag,
		partid;
l_new_part char := 'N';

l_max_partid		part.partid%TYPE;
l_marginratting		part.marginratting%TYPE;
l_manufactureralias	part.manufactureralias%TYPE;

l_techdatasku		part.techdatasku%TYPE;
l_ingramsku		part.ingramsku%TYPE;
l_meriselsku		part.meriselsku%TYPE;
l_pinacorsku		part.pinacorsku%TYPE;
l_synnexsku		part.synnexsku%TYPE;
l_dandhsku		part.dandhsku%TYPE;
l_compaqdsku		part.dandhsku%TYPE;
l_manufacturersku	part.manufacturersku%TYPE;

-- process begin marker
BEGIN
	FOR dp_rec IN dp
	-- dp_rec for loop marker
	LOOP
		l_new_part		:= 'Y';
		l_manufacturerid	:= dp_rec.manufacturerid;
		l_manufacturerpart	:= dp_rec.manufacturerpart;
		l_usagegroup		:= dp_rec.usagegroup;
		l_usageflag		:= dp_rec.usageflag;

		-- dp_rec begin marker
		BEGIN
			FOR np_rec IN np
			-- np_rec for loop marker
			LOOP
				-- np_rec begin marker
				BEGIN

					IF dp_rec.distributorid = 2
					AND np_rec.ingramsku IS NULL
					AND (np_rec.usagegroup = dp_rec.usagegroup OR np_rec.usagegroup is NULL)
					AND (np_rec.usageflag = dp_rec.usageflag OR np_rec.usageflag is NULL) THEN
						UPDATE part
						SET ingramsku   = dp_rec.distributorsku,
							effectivefrom = SYSDATE,
							lastupdateon  = SYSDATE
						WHERE rowid = np_rec.rowid;
						l_new_part := 'N';
					END IF;

					IF np_rec.isprocessed = 'N'
					OR	np_rec.partgroup IS NULL
					OR	np_rec.partdescription IS NULL 
					OR	np_rec.msrp = 0 THEN

						IF np_rec.partgroup IS NULL
						OR np_rec.isprocessed = 'N' THEN
							UPDATE part
--							SET partgroup   = dp_rec.partgroup,
--								partcategory   = dp_rec.partcategory,
							SET	partgroup   = decode(dp_rec.partgroup01,22,null,dp_rec.partgroup01),
								partcategory =
									decode(dp_rec.partcategory01,217,null,dp_rec.partcategory01),
								effectivefrom = SYSDATE,
								lastupdateon  = SYSDATE
							WHERE rowid = np_rec.rowid;
						END IF;

						IF np_rec.partdescription IS NULL
						OR np_rec.isprocessed = 'N' THEN
							UPDATE part
							SET partdescription   = dp_rec.partdescription,
								effectivefrom = SYSDATE,
								lastupdateon  = SYSDATE
							WHERE rowid = np_rec.rowid;
						END IF;

						IF np_rec.msrp = 0
						OR np_rec.isprocessed = 'N' THEN
							UPDATE part
							SET msrp   = dp_rec.msrp,
								streetprice = dp_rec.streetprice,
								effectivefrom = SYSDATE,
								lastupdateon  = SYSDATE
							WHERE rowid = np_rec.rowid;
						END IF;

						UPDATE part
						SET isprocessed = 'Y'
						WHERE rowid = np_rec.rowid;

					END IF;

					IF l_new_part = 'N' THEN
						UPDATE distpart
						SET partid = np_rec.partid
						WHERE rowid = dp_rec.rowid;
						COMMIT;
					END IF;

					IF l_new_part = 'N' THEN
						EXIT;
					END IF;

				END;
				-- np_rec end marker

			END LOOP;
			-- np_rec end loop marker
		END;
		-- dp_rec end marker

	END LOOP ;
	-- dp_rec end loop marker
	COMMIT;
END;
/