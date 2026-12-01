# mart_tp:request/check_sender
# Once a second: drop an incoming request whose sender logged off.
# (Review fix, loop 1 - the plan says requests clear when either player leaves.)
# Context: as the player holding the request.

scoreboard players operation $req mt.tmp = @s mt.tp_from
scoreboard players set $online mt.tmp 0
execute as @a if score @s mt.id = $req mt.tmp run scoreboard players set $online mt.tmp 1
execute if score $online mt.tmp matches 1 run return 0

function mart_tp:request/clear_mine
tellraw @s ["",{"nbt":"prefix.tp","storage":"mart:const","interpret":true},{"text":"The player who sent you a teleport request logged off, so it was cancelled.","color":"gray"}]
