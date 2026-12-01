# mart_area:border/show
# Once a second, for a player near an area: its outline at their feet height,
# green if they have access, red if not, seen only by them.
# Macro args: the index entry (id, x1, z1, w, d, ...). Context: as/at the player.

execute if entity @s[tag=mt.cl_nobd] run return 0
data modify storage mart:tmp acq set value {}
$data modify storage mart:tmp acq.id set value $(id)
execute store result storage mart:tmp acq.p int 1 run scoreboard players get @s mt.id
scoreboard players set $acc mt.tmp 0
execute if entity @s[tag=mt.bypass] run scoreboard players set $acc mt.tmp 1
execute if score $acc mt.tmp matches 0 store result score $acc mt.tmp run function mart_area:access/check with storage mart:tmp acq
data modify storage mart:tmp bd set value {c:"red"}
execute if score $acc mt.tmp matches 1 run data modify storage mart:tmp bd.c set value "green"
$data modify storage mart:tmp bd.x1 set value $(x1)
$data modify storage mart:tmp bd.z1 set value $(z1)
$scoreboard players set $bw mt.tmp $(w)
scoreboard players add $bw mt.tmp 1
$scoreboard players set $bdd mt.tmp $(d)
scoreboard players add $bdd mt.tmp 1
# Far edges: x2 + 1 and z2 + 1 (the outer side of the last block).
$scoreboard players set $bx2 mt.tmp $(x1)
scoreboard players operation $bx2 mt.tmp += $bw mt.tmp
$scoreboard players set $bz2 mt.tmp $(z1)
scoreboard players operation $bz2 mt.tmp += $bdd mt.tmp
execute store result storage mart:tmp bd.x2 int 1 run scoreboard players get $bx2 mt.tmp
execute store result storage mart:tmp bd.z2 int 1 run scoreboard players get $bz2 mt.tmp
function mart_area:border/rect with storage mart:tmp bd
