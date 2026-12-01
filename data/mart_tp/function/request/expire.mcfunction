# mart_tp:request/expire
# The request held by @s timed out: clear it and tell both players.
# Context: as the player holding the request.

scoreboard players operation $req mt.tmp = @s mt.tp_from
scoreboard players operation $me mt.tmp = @s mt.id
function mart_tp:request/clear_mine
tellraw @s ["",{"nbt":"prefix.tp","storage":"mart:const","interpret":true},{"text":"A teleport request to you expired.","color":"gray"}]

execute as @a if score @s mt.id = $req mt.tmp if score @s mt.tp_sent = $me mt.tmp run function mart_tp:request/expired_sender
