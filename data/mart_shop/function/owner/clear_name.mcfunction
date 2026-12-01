# mart_shop:owner/clear_name
# Removes the name of the shop @s is managing; the label shows "Shop #<id>".
# Context: as the player.

scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_shop:util/load_ctx_managed
execute if score $ok mt.tmp matches 0 run return 0
data remove storage mart:tmp shop.name
function mart_shop:util/save
execute store result score $sid mt.tmp run data get storage mart:tmp shop.id
function mart_shop:stall/refresh
tellraw @s ["",{"nbt":"prefix.shop","storage":"mart:const","interpret":true},{"text":"The shop's name was removed.","color":"gray"}]
function mart_shop:owner/view
