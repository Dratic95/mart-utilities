# mart_area:api/blocked_dest
# Used by teleports: 1 if mart:tmp dest.{dim,bx,bz} lies inside an area @s
# can't enter (no pass, not the owner, no free-access deal), else 0.
# Context: as the travelling player.

execute if entity @s[tag=mt.bypass] run return 0
function mart_area:query/at
execute if score $qhit mt.tmp matches 0 run return 0
data modify storage mart:tmp acq set value {}
execute store result storage mart:tmp acq.id int 1 run scoreboard players get $qhit mt.tmp
execute store result storage mart:tmp acq.p int 1 run scoreboard players get @s mt.id
scoreboard players set $acc mt.tmp 0
execute store result score $acc mt.tmp run function mart_area:access/check with storage mart:tmp acq
execute if score $acc mt.tmp matches 1 run return 0
return 1
