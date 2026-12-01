# Picks the reason before denying $aid.

scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_area:util/load
execute if score $ok mt.tmp matches 0 run return run function mart:util/stale
execute unless data storage mart:tmp ar{status:0} run return run function mart:util/stale
scoreboard players operation @s mt.ctx_area = $aid mt.tmp
function mart:player/forget_prices
tellraw @s ["",{"nbt":"prefix.area","storage":"mart:const","interpret":true},{"text":"Why deny it? ","color":"gray"},{"text":"[Covers a build]","color":"red","clickEvent":{"action":"run_command","value":"/trigger mt.click set 50400001"}},{"text":" "},{"text":"[Too close to others]","color":"red","clickEvent":{"action":"run_command","value":"/trigger mt.click set 50400002"}},{"text":" "},{"text":"[Other]","color":"red","clickEvent":{"action":"run_command","value":"/trigger mt.click set 50400003"}}]
