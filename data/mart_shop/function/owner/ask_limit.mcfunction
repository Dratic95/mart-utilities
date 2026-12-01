# mart_shop:owner/ask_limit - admin listings only.

scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_shop:owner/load_listing
execute if score $ok mt.tmp matches 0 run return 0
execute unless data storage mart:tmp shop{admin:1b} run return run function mart:util/stale
scoreboard players set @s mt.await 219
tellraw @s ["",{"nbt":"prefix.shop","storage":"mart:const","interpret":true},{"text":"Most items one player may sell here per ","color":"gray"},{"score":{"name":"#shop.window_s","objective":"mt.cfg"},"color":"white"},{"text":"s? Type ","color":"gray"},{"text":"/trigger amount set <number>","color":"yellow","clickEvent":{"action":"suggest_command","value":"/trigger amount set "}}]
