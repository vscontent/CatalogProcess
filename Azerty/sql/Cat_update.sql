

declare
x varchar2(200);
y varchar2(200);
z varchar2(200);
a varchar2(200);
b varchar2(200);
c varchar2(200);
d varchar2(200);
e varchar2(200);
begin
x:='Binders '||'&'||' Binding Supplies';
update az_part_new set category = 'Binding Supplies' where category =x;

x:='Calendars, Planners '||'&'||' Briefcases';
y:='Planners '||'&'||' Briefcases';
update az_part_new  set category = y where category =x;

x:='Labels, Label Makers, Tags '||'&'||' Stamps';
y:='Mailing, Packing '||'&'||' Labeling Supplies';
a:='Packing '||'&'||' Labeling Supplies';
update az_part_new  set category = a where category in(x,y);

x:='Office Equipment '||'&'||' Equipment Supplies';
y:='Paper, Pens '||'&'||' Desk Supplies';
z:='Paper, Envelopes '||'&'||' Mailers';
a:='Presentations '||'&'||' Meeting Supplies';
b:='Computer/Supplies '||'&'||' Data Storage';
c:='Forms, Record Keeping '||'&'||' Reference';
d:='Money Management '||'&'||' Lunchroom';
e:='Office Maintenance, Janitorial '||'&'||' Handling';
update az_part_new  set category = 'Office  Supplies' where category in(x,y,z,a,b,c,d,e);

x:='Packing '||'&'||' Labeling Supplies';
update az_part_new  set category = 'Packing Supplies' where category =x;
commit;
end;
/
exit;
