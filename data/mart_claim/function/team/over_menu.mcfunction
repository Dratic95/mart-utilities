# Macro args: t. Team menu line while team t is over its pool: time left.
$execute unless data storage mart_claim:data over[{t:$(t)}] run return 0
scoreboard players set $ou mt.tmp 0
$execute store result score $ou mt.tmp run data get storage mart_claim:data over[{t:$(t)}].until
scoreboard players operation $ou mt.tmp -= #now mt.tmp
execute if score $ou mt.tmp matches ..0 run scoreboard players set $ou mt.tmp 0
scoreboard players operation $oh mt.tmp = $ou mt.tmp
scoreboard players operation $oh mt.tmp /= #72000 mt.const
scoreboard players operation $om mt.tmp = $ou mt.tmp
scoreboard players operation $om mt.tmp %= #72000 mt.const
scoreboard players operation $om mt.tmp /= #1200 mt.const
tellraw @s ["",{"text":"  Over the limit: ","color":"red"},{"text":"get back within it in ","color":"gray"},{"score":{"name":"$oh","objective":"mt.tmp"},"color":"white"},{"text":"h ","color":"white"},{"score":{"name":"$om","objective":"mt.tmp"},"color":"white"},{"text":"m","color":"white"},{"text":" (server time) or the newest claims are unclaimed.","color":"gray"}]
