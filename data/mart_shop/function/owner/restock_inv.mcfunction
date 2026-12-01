# mart_shop:owner/restock_inv
# Adds every matching item from @s's inventory (up to the stock cap).

scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_shop:owner/load_listing
execute if score $ok mt.tmp matches 0 run return 0
execute if data storage mart:tmp shop{admin:1b} run return run function mart_shop:owner/admin_no_stock

execute store result score $stock mt.tmp run data get storage mart:tmp lst.stock
scoreboard players operation $max mt.tmp = #shop.stock mt.cfg
scoreboard players operation $max mt.tmp -= $stock mt.tmp
execute if score $max mt.tmp matches ..0 run return run function mart_shop:owner/stock_full
data modify storage mart:tmp tpl set from storage mart:tmp lst.item
data remove storage mart:tmp tpl.count
function mart_shop:inv/collect
execute if score $got mt.tmp matches 0 run return run tellraw @s ["",{"nbt":"prefix.shop","storage":"mart:const","interpret":true},{"text":"You aren't carrying any items that match this listing exactly.","color":"red"}]

scoreboard players operation $stock mt.tmp += $got mt.tmp
execute store result storage mart:tmp lst.stock int 1 run scoreboard players get $stock mt.tmp
execute store result score $hint mt.tmp run data get storage mart:tmp lst.hint
execute if score $seen mt.tmp > $hint mt.tmp store result storage mart:tmp lst.hint int 1 run scoreboard players get $seen mt.tmp
function mart_shop:util/save_listing
function mart_shop:owner/restocked_msg
