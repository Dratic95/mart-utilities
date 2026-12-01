# mart_tp:warmup/countdown
# Shows "Teleporting in Ns" on the action bar.

scoreboard players operation $left mt.tmp = @s mt.warm
scoreboard players operation $left mt.tmp /= #20 mt.const
title @s actionbar ["",{"text":"Teleporting in ","color":"aqua"},{"score":{"name":"$left","objective":"mt.tmp"},"color":"white"},{"text":"s","color":"aqua"}]
