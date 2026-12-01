# Macro args: i, j (character window). Stops at the first ':'.

$data modify storage mart:tmp split.c set string storage mart:tmp split.id $(i) $(j)
data modify storage mart:tmp split.q set value ":"
execute store success score $diff mt.tmp run data modify storage mart:tmp split.q set from storage mart:tmp split.c
execute if score $diff mt.tmp matches 0 run return run function mart:util/split_cut with storage mart:tmp split
scoreboard players add $i mt.tmp 1
execute if score $i mt.tmp >= $len mt.tmp run return 0
execute store result storage mart:tmp split.i int 1 run scoreboard players get $i mt.tmp
execute store result storage mart:tmp split.j int 1 run scoreboard players add $i mt.tmp 1
scoreboard players remove $i mt.tmp 1
function mart:util/split_step with storage mart:tmp split
