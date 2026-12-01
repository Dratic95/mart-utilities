# mart_shop:owner/restock_hand
# Adds the matching stack in @s's main hand to the listing's stock.

scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_shop:owner/load_listing
execute if score $ok mt.tmp matches 0 run return 0
execute if data storage mart:tmp shop{admin:1b} run return run function mart_shop:owner/admin_no_stock

data remove storage mart:tmp held
data modify storage mart:tmp held set from entity @s SelectedItem
execute unless data storage mart:tmp held.id run return run tellraw @s ["",{"nbt":"prefix.shop","storage":"mart:const","interpret":true},{"text":"Hold the items in your main hand.","color":"red"}]
data modify storage mart:tmp cmp set from storage mart:tmp held
data remove storage mart:tmp cmp.count
data modify storage mart:tmp tpl set from storage mart:tmp lst.item
data remove storage mart:tmp tpl.count
execute store success score $diff mt.tmp run data modify storage mart:tmp cmp set from storage mart:tmp tpl
execute if score $diff mt.tmp matches 1 run return run tellraw @s ["",{"nbt":"prefix.shop","storage":"mart:const","interpret":true},{"text":"That isn't exactly the same item as this listing.","color":"red"}]

execute store result score $stock mt.tmp run data get storage mart:tmp lst.stock
scoreboard players operation $room mt.tmp = #shop.stock mt.cfg
scoreboard players operation $room mt.tmp -= $stock mt.tmp
execute if score $room mt.tmp matches ..0 run return run function mart_shop:owner/stock_full
execute store result score $count mt.tmp run data get storage mart:tmp held.count
scoreboard players operation $take mt.tmp = $count mt.tmp
execute if score $take mt.tmp > $room mt.tmp run scoreboard players operation $take mt.tmp = $room mt.tmp
scoreboard players operation $rest mt.tmp = $count mt.tmp
scoreboard players operation $rest mt.tmp -= $take mt.tmp
function mart_shop:inv/set_hand

scoreboard players operation $stock mt.tmp += $take mt.tmp
execute store result storage mart:tmp lst.stock int 1 run scoreboard players get $stock mt.tmp
execute store result score $hint mt.tmp run data get storage mart:tmp lst.hint
execute if score $count mt.tmp > $hint mt.tmp store result storage mart:tmp lst.hint int 1 run scoreboard players get $count mt.tmp
function mart_shop:util/save_listing
scoreboard players operation $got mt.tmp = $take mt.tmp
function mart_shop:owner/restocked_msg
