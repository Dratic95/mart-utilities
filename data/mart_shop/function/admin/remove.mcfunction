# mart_shop:admin/remove
# OP: /function mart_shop:admin/remove {id:12}
# Deletes any shop at once (its stock is lost). Use for abandoned shops.

$scoreboard players set $sid mt.tmp $(id)
scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_shop:util/load
execute if score $ok mt.tmp matches 0 run return run tellraw @s ["",{"nbt":"prefix.shop","storage":"mart:const","interpret":true},{"text":"There's no shop with that id.","color":"red"}]
function mart_shop:stall/remove
$data remove storage mart_shop:data shops[{id:$(id)}]
tellraw @s ["",{"nbt":"prefix.shop","storage":"mart:const","interpret":true},{"text":"Shop removed. If its stall was in an unloaded area it disappears the next time someone clicks it.","color":"gray"}]
