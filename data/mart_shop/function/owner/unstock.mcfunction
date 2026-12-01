# mart_shop:owner/unstock
# Takes $n stacks (1-9) of stock back out to @s.

scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_shop:owner/load_listing
execute if score $ok mt.tmp matches 0 run return 0
execute if data storage mart:tmp shop{admin:1b} run return run function mart_shop:owner/admin_no_stock
execute unless score $n mt.tmp matches 1..9 run return run function mart:util/stale

execute store result score $stock mt.tmp run data get storage mart:tmp lst.stock
execute if score $stock mt.tmp matches ..0 run return run tellraw @s ["",{"nbt":"prefix.shop","storage":"mart:const","interpret":true},{"text":"There's nothing in stock to take out.","color":"red"}]
execute store result score $hint mt.tmp run data get storage mart:tmp lst.hint
scoreboard players operation $give mt.tmp = $hint mt.tmp
scoreboard players operation $give mt.tmp *= $n mt.tmp
execute if score $give mt.tmp > $stock mt.tmp run scoreboard players operation $give mt.tmp = $stock mt.tmp
scoreboard players operation $stock mt.tmp -= $give mt.tmp
execute store result storage mart:tmp lst.stock int 1 run scoreboard players get $stock mt.tmp
function mart_shop:util/save_listing

scoreboard players operation $got mt.tmp = $give mt.tmp
data modify storage mart:tmp tpl set from storage mart:tmp lst.item
function mart_shop:inv/deliver
tellraw @s ["",{"nbt":"prefix.shop","storage":"mart:const","interpret":true},{"text":"Took out ","color":"gray"},{"score":{"name":"$got","objective":"mt.tmp"},"color":"white"},{"text":". Left in stock: ","color":"gray"},{"score":{"name":"$stock","objective":"mt.tmp"},"color":"white"},{"text":".","color":"gray"}]
