# mart_claim:buy/ask - waits for /trigger amount set <chunks>.
scoreboard players set @s mt.await 612
tellraw @s ["",{"nbt":"prefix.land","storage":"mart:const","interpret":true},{"text":"How many chunks? Type ","color":"gray"},{"text":"/trigger amount set <number>","color":"yellow","clickEvent":{"action":"suggest_command","value":"/trigger amount set "},"hoverEvent":{"action":"show_text","contents":"Click to start typing"}}]
