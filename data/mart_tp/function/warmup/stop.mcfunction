# mart_tp:warmup/stop
# Ends a warmup (finished or cancelled) and removes the player's anchor.

scoreboard players reset @s mt.warm
scoreboard players reset @s mt.warm_act
scoreboard players reset @s mt.warm_arg
function mart_tp:warmup/kill_anchor
