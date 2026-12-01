# mart_bank:pay/ask_custom

execute unless score @s mt.ctx_player matches 1.. run return run function mart:util/stale
scoreboard players set @s mt.await 112
tellraw @s ["",{"nbt":"prefix.bank","storage":"mart:const","interpret":true},{"text":"How many MB? Type ","color":"gray"},{"text":"/trigger amount set <number>","color":"yellow","clickEvent":{"action":"suggest_command","value":"/trigger amount set "},"hoverEvent":{"action":"show_text","contents":"Click to start typing"}}]
