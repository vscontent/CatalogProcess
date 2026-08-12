update BLACKBOX_PART
set
partgroup = substr(CATEGORY || ' >', 0, instr(CATEGORY,'>',1) - 2),
partcategory =  substr(CATEGORY || ' >', instr(CATEGORY || ' >','>',1) + 2, instr(CATEGORY || ' >','>',1,2) -(instr(CATEGORY || ' >','>',1) + 2));

exit;