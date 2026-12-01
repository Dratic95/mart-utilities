# mart_shop:owner/set_limit - Input: $num (0 = no limit).

scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_shop:owner/load_listing
execute if score $ok mt.tmp matches 0 run return 0
execute unless data storage mart:tmp shop{admin:1b} run return run function mart:util/stale
execute unless score $num mt.tmp matches 0..1000000 run return run function mart:util/stale
execute store result storage mart:tmp lst.limit int 1 run scoreboard players get $num mt.tmp
data modify storage mart:tmp lst.sold set value []
function mart_shop:util/save_listing
function mart_shop:owner/listing_view
