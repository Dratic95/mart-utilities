# mart_bank:deposit/ask_custom
# Waits for /trigger amount set <n> (number of diamonds).

scoreboard players set @s mt.await 103
tellraw @s ["",{"nbt":"prefix.bank","storage":"mart:const","interpret":true},{"text":"How many diamonds? Type ","color":"gray"},{"text":"/trigger amount set <number>","color":"yellow","clickEvent":{"action":"suggest_command","value":"/trigger amount set "},"hoverEvent":{"action":"show_text","contents":"Click to start typing"}}]
