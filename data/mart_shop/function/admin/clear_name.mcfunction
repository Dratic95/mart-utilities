# mart_shop:admin/clear_name
# OP: /function mart_shop:admin/clear_name {id:12}
# Removes any shop's name (for example a rude one). The stall label updates now
# if it is loaded, otherwise the next time someone opens the shop.

$scoreboard players set $sid mt.tmp $(id)
scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_shop:util/load
execute if score $ok mt.tmp matches 0 run return run tellraw @s ["",{"nbt":"prefix.shop","storage":"mart:const","interpret":true},{"text":"There's no shop with that id.","color":"red"}]
data remove storage mart:tmp shop.name
function mart_shop:util/save
function mart_shop:stall/refresh
tellraw @s ["",{"nbt":"prefix.shop","storage":"mart:const","interpret":true},{"text":"The shop's name was removed.","color":"gray"}]
