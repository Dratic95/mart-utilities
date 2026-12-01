# mart_tp:request/displaced_sender
# Context: as the player whose request was replaced.

scoreboard players reset @s mt.tp_sent
tellraw @s ["",{"nbt":"prefix.tp","storage":"mart:const","interpret":true},{"text":"Your request to ","color":"gray"},{"selector":"@a[tag=mt.tgt,limit=1]","color":"white"},{"text":" was replaced by a newer request from someone else.","color":"gray"}]
