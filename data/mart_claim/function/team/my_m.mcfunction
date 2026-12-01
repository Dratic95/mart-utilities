# Macro args: p.
$execute if data storage mart_claim:data pt."$(p)" store result score $tmy mt.tmp run data get storage mart_claim:data pt."$(p)"
execute unless score $tmy mt.tmp matches 1000001.. run return 0
execute store result storage mart:tmp tq.t int 1 run scoreboard players get $tmy mt.tmp
function mart_claim:team/role_m with storage mart:tmp tq
