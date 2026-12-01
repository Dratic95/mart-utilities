# mart_area:request/cancel - owner withdraws a pending request ($aid).

scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_area:util/load
execute if score $ok mt.tmp matches 0 run return run function mart:util/stale
execute unless data storage mart:tmp ar{status:0} run return run function mart:util/stale
execute unless function mart_area:util/is_owner run return run function mart:util/no_permission
function mart_area:util/delete_record
tellraw @s ["",{"nbt":"prefix.area","storage":"mart:const","interpret":true},{"text":"Request cancelled.","color":"gray"}]
