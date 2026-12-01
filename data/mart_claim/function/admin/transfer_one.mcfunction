# Macro args: k, d, x, z (the chunk), f (old owner), t (new owner). Stale
# entries (gone or someone else's) are skipped (review fix, teams loop 3).
$execute unless data storage mart_claim:data chunks."$(k)"{o:$(f)} run return 0
scoreboard players add $count mt.tmp 1
$data modify storage mart_claim:data chunks."$(k)".o set value $(t)
$data modify storage mart_claim:data owners."$(t)".c append value {k:"$(k)",d:"$(d)",x:$(x),z:$(z)}
