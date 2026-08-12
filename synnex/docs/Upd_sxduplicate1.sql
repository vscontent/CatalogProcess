Declare cursor c1 is
select productid, description from etilize.et_productdescriptions 
where (productid, length(description)) in
(select productid, Max(length(description)) from etilize.et_productdescriptions
group by productid);
begin
for i in c1 loop
       begin
              update  et_productdescriptions set type='999'
		where productid=i.productid and description=i.description;
		commit;		
     	end;
      end loop;
  END;
/