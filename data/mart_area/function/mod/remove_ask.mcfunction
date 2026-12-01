
scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_area:util/load
execute if score $ok mt.tmp matches 0 run return run function mart:util/stale
execute unless data storage mart:tmp ar{status:1} run return run function mart:util/stale
scoreboard players operation @s mt.ctx_area = $aid mt.tmp
function mart:player/forget_prices
tellraw @s ["",{"nbt":"prefix.area","storage":"mart:const","interpret":true},{"text":"Remove area #","color":"gray"},{"score":{"name":"$aid","objective":"mt.tmp"},"color":"white"},{"text":"? Its owner is told and running passes end. ","color":"gray"},{"text":"[Yes, remove it]","color":"red","clickEvent":{"action":"run_command","value":"/trigger mt.click set 51100000"}}]
