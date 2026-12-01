# mart_tp:request/expired_sender
# Context: as the player whose outgoing request timed out.

scoreboard players reset @s mt.tp_sent
tellraw @s ["",{"nbt":"prefix.tp","storage":"mart:const","interpret":true},{"text":"Your teleport request expired.","color":"gray"}]
