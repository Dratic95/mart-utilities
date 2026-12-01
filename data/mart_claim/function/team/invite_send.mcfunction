# mart_claim:team/invite_send
# Invites player $arg (online, not in a team) to @s's team for 60 seconds.

scoreboard players operation $tp mt.tmp = $arg mt.tmp
execute if score $tp mt.tmp = @s mt.id run return run function mart:util/stale
# team/no_team (run as the target) overwrites $tmy: keep ours.
scoreboard players operation $tmine mt.tmp = $tmy mt.tmp
scoreboard players set $tonline mt.tmp 0
execute as @a if score @s mt.id = $tp mt.tmp if function mart_claim:team/no_team run scoreboard players set $tonline mt.tmp 1
scoreboard players operation $tmy mt.tmp = $tmine mt.tmp
execute if score $tonline mt.tmp matches 0 run return run tellraw @s ["",{"nbt":"prefix.team","storage":"mart:const","interpret":true},{"text":"They are offline or already in a team.","color":"red"}]
data modify storage mart:tmp tm set value {}
execute store result storage mart:tmp tm.t int 1 run scoreboard players get $tmy mt.tmp
function mart_claim:team/load with storage mart:tmp tm
execute store result score $tn mt.tmp run data get storage mart:tmp team.m
execute if score $tn mt.tmp >= #cl.tsize mt.cfg run return run tellraw @s ["",{"nbt":"prefix.team","storage":"mart:const","interpret":true},{"text":"Your team is full (","color":"red"},{"score":{"name":"#cl.tsize","objective":"mt.cfg"},"color":"white"},{"text":" members).","color":"red"}]
data modify storage mart:tmp ivw set value {}
execute store result storage mart:tmp ivw.p int 1 run scoreboard players get $tp mt.tmp
execute store result storage mart:tmp ivw.t int 1 run scoreboard players get $tmy mt.tmp
scoreboard players operation $ivu mt.tmp = #now mt.tmp
scoreboard players add $ivu mt.tmp 1200
execute store result storage mart:tmp ivw.until int 1 run scoreboard players get $ivu mt.tmp
function mart_claim:team/invite_write with storage mart:tmp ivw
execute as @a if score @s mt.id = $tp mt.tmp run function mart_claim:team/invite_tell
tellraw @s ["",{"nbt":"prefix.team","storage":"mart:const","interpret":true},{"text":"Invite sent. It runs out in 60 seconds.","color":"green"}]
