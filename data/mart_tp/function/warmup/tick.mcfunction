# mart_tp:warmup/tick
# Context: as/at a player whose warmup is running (mt.warm >= 1).

# Only this player's own anchor counts: standing on someone else's warmup spot
# used to keep the warmup alive (stress fix, crowd suite).
scoreboard players operation $wid mt.tmp = @s mt.id
scoreboard players set $own mt.tmp 0
execute as @e[type=marker,tag=mt.anchor,distance=..0.6] if score @s mt.id = $wid mt.tmp run scoreboard players set $own mt.tmp 1
execute if score $own mt.tmp matches 0 run return run function mart_tp:warmup/cancel_moved
execute if score @s mt.hurt matches 1.. run return run function mart_tp:warmup/cancel_hurt

scoreboard players remove @s mt.warm 1
execute if score @s mt.warm matches ..0 run return run function mart_tp:warmup/finish

# Action-bar countdown once per second.
scoreboard players operation $r mt.tmp = @s mt.warm
scoreboard players operation $r mt.tmp %= #20 mt.const
execute if score $r mt.tmp matches 0 run function mart_tp:warmup/countdown
