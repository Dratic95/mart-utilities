# Input: $aid = period (1 = hour, 2 = day, 3 = week).

scoreboard players operation $period mt.tmp = $aid mt.tmp
scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_area:manage/load_owned
execute if score $ok mt.tmp matches 0 run return 0
execute unless score $period mt.tmp matches 1..3 run return run function mart:util/stale
# Own score: mt.ctx_qty is the pay amount, and sharing it let a stale pay
# [Confirm] pay the period number (stress fix).
scoreboard players operation @s mt.ctx_period = $period mt.tmp
scoreboard players set @s mt.await 404
tellraw @s ["",{"nbt":"prefix.area","storage":"mart:const","interpret":true},{"text":"Price in MB? Type ","color":"gray"},{"text":"/trigger amount set <price>","color":"yellow","clickEvent":{"action":"suggest_command","value":"/trigger amount set "}}]
