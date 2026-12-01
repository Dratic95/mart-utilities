
scoreboard players operation $aid mt.tmp = @s mt.ctx_area
scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_area:util/load
execute if score $ok mt.tmp matches 0 run return run function mart:util/stale
execute unless data storage mart:tmp ar{status:1} run return run function mart:util/stale
function mart_area:util/delete_record
scoreboard players set $k mt.tmp 3
scoreboard players set $b mt.tmp 0
function mart_area:util/notify_owner
scoreboard players reset @s mt.ctx_area
tellraw @s ["",{"nbt":"prefix.area","storage":"mart:const","interpret":true},{"text":"Area removed and the owner has been told.","color":"gray"}]
