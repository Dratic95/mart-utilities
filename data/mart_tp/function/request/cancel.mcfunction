# mart_tp:request/cancel
# Withdraws @s's outgoing request, if the target still holds it.
# Context: as the sender.

execute unless score @s mt.tp_sent matches 1.. run return run tellraw @s ["",{"nbt":"prefix.tp","storage":"mart:const","interpret":true},{"text":"You don't have an outgoing request.","color":"red"}]

scoreboard players operation $target mt.tmp = @s mt.tp_sent
scoreboard players operation $me mt.tmp = @s mt.id
scoreboard players reset @s mt.tp_sent

# Only clear it if the target's request is still ours (a newer one may have replaced it).
tag @a[tag=mt.tgt] remove mt.tgt
execute as @a if score @s mt.id = $target mt.tmp if score @s mt.tp_from = $me mt.tmp run tag @s add mt.tgt
execute as @a[tag=mt.tgt] run function mart_tp:request/clear_mine
tellraw @a[tag=mt.tgt] ["",{"nbt":"prefix.tp","storage":"mart:const","interpret":true},{"selector":"@s","color":"white"},{"text":" cancelled their teleport request.","color":"gray"}]
tag @a[tag=mt.tgt] remove mt.tgt

tellraw @s ["",{"nbt":"prefix.tp","storage":"mart:const","interpret":true},{"text":"Request cancelled.","color":"gray"}]
