declare 
cursor Upd_part is 
select rowid, pt.* from part pt
where ustsku is not null and nvl(internolixsku,0) = 0;

l_prod_desc varchar2(4000);
l_lg_item_desc varchar2(4000);
l_con_item_cop varchar2(4000);
l_sgl_img varchar2(255);
l_KEYWRDS varchar2(4000);

begin
-- Update VARPart for missing fields ----
for part_rec in upd_part
loop
	l_prod_desc := '';
	l_lg_item_desc :='';
	l_con_item_cop := '';
	l_sgl_img :='';

	begin
	select prod_desc, lg_item_desc, con_item_cop, sgl_img , KEYWRDS  
	into l_prod_desc, l_lg_item_desc, l_con_item_cop, l_sgl_img, l_KEYWRDS 
	from us_item 
	where pfx_num= substr(part_rec.ustsku,1,3)
	and stk_num = substr(part_rec.ustsku,4,25);
	
	update part p
	set  longdescription = l_lg_item_desc||' '||l_con_item_cop,
	searchstring = substr(searchstring || l_KEYWRDS,1,650),
	imagefilename  = decode(l_sgl_img, 'NOA.JPG', p.imagefilename, l_sgl_img)
	where rowid = part_rec.rowid;
	
	Exception 
		when no_data_found then 
			l_sgl_img := 'NOA.JPG';
	End;

end loop; -- for part_rec
commit;
end;
/