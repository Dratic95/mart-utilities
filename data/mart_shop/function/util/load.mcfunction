# mart_shop:util/load
# Copies shop $sid into mart:tmp shop. Returns 1 if it exists.

data remove storage mart:tmp shop
data modify storage mart:tmp sa set value {}
execute store result storage mart:tmp sa.id int 1 run scoreboard players get $sid mt.tmp
function mart_shop:util/load_id with storage mart:tmp sa
execute unless data storage mart:tmp shop.id run return 0
return 1
