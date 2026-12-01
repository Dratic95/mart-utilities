# mart_tp:rtp/cooldown_msg
# Time left on the RTP cooldown, shown in minutes and seconds.

scoreboard players operation $left mt.tmp = @s mt.rtp_cd
scoreboard players operation $left mt.tmp -= #now mt.tmp
scoreboard players add $left mt.tmp 19
scoreboard players operation $left mt.tmp /= #20 mt.const
scoreboard players operation $min mt.tmp = $left mt.tmp
scoreboard players operation $min mt.tmp /= #60 mt.const
scoreboard players operation $left mt.tmp %= #60 mt.const
tellraw @s ["",{"nbt":"prefix.tp","storage":"mart:const","interpret":true},{"text":"Random teleport is on cooldown for ","color":"red"},{"score":{"name":"$min","objective":"mt.tmp"},"color":"white"},{"text":"m ","color":"red"},{"score":{"name":"$left","objective":"mt.tmp"},"color":"white"},{"text":"s.","color":"red"}]
