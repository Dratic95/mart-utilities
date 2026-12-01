# Context: as the player, positioned at the new stall block centre.

scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_shop:stall/check_spot
execute if score $ok mt.tmp matches 0 run return 0
execute store result score $sid mt.tmp run data get storage mart:tmp shop.id
function mart_shop:stall/remove
execute store result storage mart:tmp shop.x int 1 run scoreboard players get $px mt.tmp
execute store result storage mart:tmp shop.y int 1 run scoreboard players get $py mt.tmp
execute store result storage mart:tmp shop.z int 1 run scoreboard players get $pz mt.tmp
data modify storage mart:tmp shop.dim set from entity @s Dimension
function mart_tp:util/dim_name
data modify storage mart:tmp shop.dn set from storage mart:tmp dn
function mart_shop:util/save
function mart_shop:stall/spawn
tellraw @s ["",{"nbt":"prefix.shop","storage":"mart:const","interpret":true},{"text":"Stall moved.","color":"gray"}]
