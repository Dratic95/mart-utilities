# mart_area:request/load_draft
# Reads @s's two corners into $rx1 $rz1 $rx2 $rz2 (sorted) and $rw $rd
# (side lengths). $rok: 1 = a corner is missing, 2 = different dimensions,
# 3 = ready. The draft's dimension is left in mart:tmp drf.c1.dim.

scoreboard players set $rok mt.tmp 1
data remove storage mart:tmp drf
data modify storage mart:tmp args set value {}
execute store result storage mart:tmp args.p int 1 run scoreboard players get @s mt.id
function mart_area:request/load_draft_m with storage mart:tmp args
execute unless data storage mart:tmp drf.c1 run return 0
execute unless data storage mart:tmp drf.c2 run return 0
data modify storage mart:tmp qd set from storage mart:tmp drf.c1.dim
execute store success score $diff mt.tmp run data modify storage mart:tmp qd set from storage mart:tmp drf.c2.dim
execute if score $diff mt.tmp matches 1 run return run scoreboard players set $rok mt.tmp 2

execute store result score $rx1 mt.tmp run data get storage mart:tmp drf.c1.x
execute store result score $rz1 mt.tmp run data get storage mart:tmp drf.c1.z
execute store result score $rx2 mt.tmp run data get storage mart:tmp drf.c2.x
execute store result score $rz2 mt.tmp run data get storage mart:tmp drf.c2.z
execute if score $rx1 mt.tmp > $rx2 mt.tmp run scoreboard players operation $rx1 mt.tmp >< $rx2 mt.tmp
execute if score $rz1 mt.tmp > $rz2 mt.tmp run scoreboard players operation $rz1 mt.tmp >< $rz2 mt.tmp
scoreboard players operation $rw mt.tmp = $rx2 mt.tmp
scoreboard players operation $rw mt.tmp -= $rx1 mt.tmp
scoreboard players add $rw mt.tmp 1
scoreboard players operation $rd mt.tmp = $rz2 mt.tmp
scoreboard players operation $rd mt.tmp -= $rz1 mt.tmp
scoreboard players add $rd mt.tmp 1
scoreboard players set $rok mt.tmp 3
