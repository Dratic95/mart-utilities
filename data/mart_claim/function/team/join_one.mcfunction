# Macro args: k, d, x, z (a chunk), t (team), p (its claimer). $v and
# mart:tmp dne hold the team's land rules. Counts joined chunks in $tjk.
# A stale list entry (the chunk is gone or someone else's now) is skipped, so
# it can't create a phantom record or take another owner's chunk.
# (Review fix, teams loop 1.)
$execute unless data storage mart_claim:data chunks."$(k)"{o:$(p)} run return 0
scoreboard players add $tjk mt.tmp 1
$data modify storage mart_claim:data chunks."$(k)".o set value $(t)
$data modify storage mart_claim:data chunks."$(k)".by set value $(p)
$execute if data storage mart_claim:data chunks."$(k)"{c:0b} store result storage mart_claim:data chunks."$(k)".v int 1 run scoreboard players get $v mt.tmp
$execute if data storage mart_claim:data chunks."$(k)"{c:0b} run data modify storage mart_claim:data chunks."$(k)".ne set from storage mart:tmp dne
$data modify storage mart_claim:data owners."$(t)".c append value {k:"$(k)",d:"$(d)",x:$(x),z:$(z),by:$(p)}
