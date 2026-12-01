# Draws pg[0] while rows remain on this page.

execute unless data storage mart:tmp pg[0] run return 0
execute if score $left mt.tmp matches ..0 run return 0

data modify storage mart:tmp row set value {}
data modify storage mart:tmp row.slot set from storage mart:tmp pg[0].slot
data modify storage mart:tmp row.iid set from storage mart:tmp pg[0].iid
data modify storage mart:tmp row.ns set from storage mart:tmp pg[0].ns
data modify storage mart:tmp row.path set from storage mart:tmp pg[0].path
data modify storage mart:tmp row.mark set from storage mart:tmp pg[0].mark
data modify storage mart:tmp row.price set from storage mart:tmp pg[0].price
data modify storage mart:tmp row.stock set from storage mart:tmp pg[0].stock
data modify storage mart:tmp row.buyback set from storage mart:tmp pg[0].buyback
execute store result score $c mt.tmp run data get storage mart:tmp pg[0].slot
execute if score $owner_view mt.tmp matches 1 run scoreboard players add $c mt.tmp 20300000
execute if score $owner_view mt.tmp matches 0 run scoreboard players add $c mt.tmp 21200000
execute store result storage mart:tmp row.code int 1 run scoreboard players get $c mt.tmp

execute if data storage mart:tmp shop{admin:1b} run function mart_shop:util/row_admin with storage mart:tmp row
execute if data storage mart:tmp shop{admin:0b} if data storage mart:tmp row{stock:0} run function mart_shop:util/row_soldout with storage mart:tmp row
execute if data storage mart:tmp shop{admin:0b} unless data storage mart:tmp row{stock:0} run function mart_shop:util/row_player with storage mart:tmp row

data remove storage mart:tmp pg[0]
scoreboard players remove $left mt.tmp 1
function mart_shop:util/page_step
