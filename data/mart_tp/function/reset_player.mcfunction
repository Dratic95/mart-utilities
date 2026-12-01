# mart_tp:reset_player
# Clears a player's session teleport state on join/rejoin (cooldowns stay).
# Context: as the player.

scoreboard players reset @s mt.tp_from
scoreboard players reset @s mt.tp_type
scoreboard players reset @s mt.tp_until
scoreboard players reset @s mt.tp_sent
# A request this player sent before logging off is cancelled on the target's
# side too: a quick relog used to leave it live, and accepting it still pulled
# or sent the player (stress fix, disconnect suite).
scoreboard players operation $trme mt.tmp = @s mt.id
execute as @a if score @s mt.tp_from = $trme mt.tmp run tellraw @s ["",{"nbt":"prefix.tp","storage":"mart:const","interpret":true},{"text":"The player who sent you a teleport request logged off, so it was cancelled.","color":"gray"}]
execute as @a if score @s mt.tp_from = $trme mt.tmp run function mart_tp:request/clear_mine
scoreboard players reset @s mt.warm
scoreboard players reset @s mt.warm_act
scoreboard players reset @s mt.warm_arg
