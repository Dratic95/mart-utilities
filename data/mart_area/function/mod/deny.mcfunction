# Denies the moderator's selected request. Input: $aid = reason (1-3).

scoreboard players operation $b mt.tmp = $aid mt.tmp
execute unless score $b mt.tmp matches 1..3 run return run function mart:util/stale
scoreboard players operation $aid mt.tmp = @s mt.ctx_area
scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_area:util/load
execute if score $ok mt.tmp matches 0 run return run function mart:util/stale
execute unless data storage mart:tmp ar{status:0} run return run function mart:util/stale
function mart_area:util/delete_record
scoreboard players set $k mt.tmp 2
function mart_area:util/notify_owner
scoreboard players reset @s mt.ctx_area
tellraw @s ["",{"nbt":"prefix.area","storage":"mart:const","interpret":true},{"text":"Request denied and the owner has been told.","color":"gray"}]
