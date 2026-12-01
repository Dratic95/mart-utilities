# mart_area:mod/preview
# Teleports the moderator to area $aid and outlines it for 30 seconds
# (particles only they can see). /trigger back returns them afterwards.

scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_area:util/load
execute if score $ok mt.tmp matches 0 run return run function mart:util/stale
function mart_tp:back/save_here
ride @s dismount
data modify storage mart:tmp pc set value {}
data modify storage mart:tmp pc.dim set from storage mart:tmp ar.dim
execute store result score $cx mt.tmp run data get storage mart:tmp ar.x1
execute store result score $c mt.tmp run data get storage mart:tmp ar.x2
scoreboard players operation $cx mt.tmp += $c mt.tmp
scoreboard players operation $cx mt.tmp /= #2 mt.const
execute store result score $cz mt.tmp run data get storage mart:tmp ar.z1
execute store result score $c mt.tmp run data get storage mart:tmp ar.z2
scoreboard players operation $cz mt.tmp += $c mt.tmp
scoreboard players operation $cz mt.tmp /= #2 mt.const
execute store result storage mart:tmp pc.x int 1 run scoreboard players get $cx mt.tmp
execute store result storage mart:tmp pc.z int 1 run scoreboard players get $cz mt.tmp
function mart_area:mod/preview_tp with storage mart:tmp pc
scoreboard players set @s mt.preview 30
scoreboard players operation @s mt.prev_id = $aid mt.tmp
tellraw @s ["",{"nbt":"prefix.area","storage":"mart:const","interpret":true},{"text":"Showing area #","color":"gray"},{"score":{"name":"$aid","objective":"mt.tmp"},"color":"white"},{"text":" for 30 seconds. ","color":"gray"},{"text":"/trigger back","color":"yellow","clickEvent":{"action":"run_command","value":"/trigger back"}},{"text":" takes you back.","color":"gray"}]
