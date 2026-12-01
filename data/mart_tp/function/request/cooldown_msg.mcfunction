# mart_tp:request/cooldown_msg
# Tells @s how many seconds are left on their TPA cooldown (rounded up).

scoreboard players operation $left mt.tmp = @s mt.tp_cd
scoreboard players operation $left mt.tmp -= #now mt.tmp
scoreboard players add $left mt.tmp 19
scoreboard players operation $left mt.tmp /= #20 mt.const
tellraw @s ["",{"nbt":"prefix.tp","storage":"mart:const","interpret":true},{"text":"Please wait ","color":"red"},{"score":{"name":"$left","objective":"mt.tmp"},"color":"white"},{"text":"s before sending another request.","color":"red"}]
