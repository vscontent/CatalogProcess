
update arlington_part set MANUFACTURERPART=substr(MANUFACTURERPART,4,length(MANUFACTURERPART));
commit;
exit;