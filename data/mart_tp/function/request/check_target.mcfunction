# mart_tp:request/check_target
# Once a second: forget an outgoing request whose target logged off (their
# side is wiped when they rejoin). (Review fix, loop 1.)
# Context: as the sender.

scoreboard players operation $tgt mt.tmp = @s mt.tp_sent
scoreboard players set $online mt.tmp 0
execute as @a if score @s mt.id = $tgt mt.tmp run scoreboard players set $online mt.tmp 1
execute if score $online mt.tmp matches 1 run return 0

scoreboard players reset @s mt.tp_sent
tellraw @s ["",{"nbt":"prefix.tp","storage":"mart:const","interpret":true},{"text":"The player you sent a teleport request to logged off, so it was cancelled.","color":"gray"}]
