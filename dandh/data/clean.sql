delete from dh_part where c2 in (
610, 9555, 9554, 9552, 9530, 9525, 9520, 9515, 9510, 9930,
9570, 610, 1110, 1120, 1130, 1140, 1150, 1120, 1210, 630,
620, 1230, 1305, 1320, 1330, 1350, 1360, 1370, 1380, 2631,
2620, 2490, 2480, 2475, 2465, 2460, 2450, 2440, 2420, 2415,
2410, 1390);

--update dh_part set msrp = substr(msrp,1,length(ltrim(rtrim(msrp)))/3);

--update dh_part set msrp = replace(msrp, ',','');

--update dh_part set msrp = replace(msrp, ' ','');
--commit;

delete from dh_c2
where c2 in (
610, 9555, 9554, 9552, 9530, 9525, 9520, 9515, 9510, 9930,
9570, 610, 1110, 1120, 1130, 1140, 1150, 1120, 1210, 630,
620, 1230, 1305, 1320, 1330, 1350, 1360, 1370, 1380, 2631,
2620, 2490, 2480, 2475, 2465, 2460, 2450, 2440, 2420, 2415,
2410, 1390);
commit;

----------------delta addition techdata----------
-- insert into td_price
-- select * from omnit_td_price a where not exists (select 1 from td_price where part_num=a.part_num)
-- and status!=4;

-----delta addition in im_partfull----------

--truncate table im_partfull;
--commit;

--insert into im_partfull
--select * from im_partfull_delta;
--commit; --commented by prithvi

--insert into im_partfull
--select * from im_partfull_delta a
--where not exists (select 1 from im_partfull where part_no=a.part_no);
--commit;

--truncate table im_partfull_ca;
--commit;

--insert into im_partfull_ca
--select * from im_partfull_delta_ca;
--commit;

--insert into im_partfull_ca
--select * from im_partfull_delta_ca a
--where not exists (select 1 from im_partfull_ca where part_no=a.part_no);
--commit;

quit;