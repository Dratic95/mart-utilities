# mart_shop:customer/ask_qty

execute unless score @s mt.ctx_item matches 1.. run return run function mart:util/stale
scoreboard players set @s mt.await 214
execute if score @s mt.ctx_per matches 2.. run return run tellraw @s ["",{"nbt":"prefix.shop","storage":"mart:const","interpret":true},{"text":"How many bundles of ","color":"gray"},{"score":{"name":"@s","objective":"mt.ctx_per"},"color":"white"},{"text":"? Type ","color":"gray"},{"text":"/trigger amount set <number>","color":"yellow","clickEvent":{"action":"suggest_command","value":"/trigger amount set "}}]
tellraw @s ["",{"nbt":"prefix.shop","storage":"mart:const","interpret":true},{"text":"How many? Type ","color":"gray"},{"text":"/trigger amount set <number>","color":"yellow","clickEvent":{"action":"suggest_command","value":"/trigger amount set "}},{"text":" (max ","color":"gray"},{"score":{"name":"#shop.buy","objective":"mt.cfg"},"color":"white"},{"text":" at once)","color":"gray"}]
