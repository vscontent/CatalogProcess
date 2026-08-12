-- Remove duplicate Synnex SKUs

create table temp as
select synnexsku from part
group by synnexsku
having count(synnexsku) > 1;


declare cursor c1 is
select min(partid) minpartid, synnexsku from part 
where synnexsku in ( select synnexsku from temp)
group by synnexsku;

begin
	for sku in c1 
	loop
		update part set synnexsku = null
		where partid > sku.minpartid
		and   synnexsku = sku.synnexsku;

	end loop;
end;

-- Remove in DistPart itselfA
drop table temp;

create table temp as
select distributorsku from distpart
where distributorid = 15
group by distributorsku
having count(distributorsku) > 1;

select count(1) from temp;
-- If the above count > 0 then run following...

declare cursor c1 is
select distributorsku, min(rowid) minrowid from distpart
where distributorsku in (select distributorsku from temp)
and distributorid = 15
group by distributorsku
;

begin
	for sku in c1
	loop
		delete from distpart
		where distributorsku = sku.distributorsku
		and distributorid = 15
		and rowid != sku.minrowid;
	end loop;
end;

