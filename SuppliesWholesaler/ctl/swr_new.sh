rm SWR_dquote.csv

while IFS= read -r line
 do 
 echo $line'"' >>SWR_dquote.csv
 
 done < swr_new.bad