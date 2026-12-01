# mart_area:util/load
# Copies area $aid into mart:tmp ar. Returns 1 if it exists.

data remove storage mart:tmp ar
data modify storage mart:tmp aa set value {}
execute store result storage mart:tmp aa.id int 1 run scoreboard players get $aid mt.tmp
function mart_area:util/load_id with storage mart:tmp aa
execute unless data storage mart:tmp ar.id run return 0
return 1
