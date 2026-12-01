# mart_area:index/remove - drops area $aid from the index and hot list.
data modify storage mart:tmp aa set value {}
execute store result storage mart:tmp aa.id int 1 run scoreboard players get $aid mt.tmp
function mart_area:index/remove_id with storage mart:tmp aa
