# mart_tp:warmup/finish
# Warmup completed: re-check the destination, then teleport.

scoreboard players operation $act mt.tmp = @s mt.warm_act
scoreboard players operation $arg mt.tmp = @s mt.warm_arg
function mart_tp:warmup/stop

scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_tp:move/resolve
execute if score $ok mt.tmp matches 1 run function mart_tp:move/perform
