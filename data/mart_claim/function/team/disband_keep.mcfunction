# Macro args: k, d, x, z, p. The chunk becomes p's own land with p's rules.
$data modify storage mart_claim:data chunks."$(k)".o set value $(p)
$execute if data storage mart_claim:data chunks."$(k)"{c:0b} store result storage mart_claim:data chunks."$(k)".v int 1 run scoreboard players get $v mt.tmp
$execute if data storage mart_claim:data chunks."$(k)"{c:0b} run data modify storage mart_claim:data chunks."$(k)".ne set from storage mart:tmp dne
$data modify storage mart_claim:data owners."$(p)".c append value {k:"$(k)",d:"$(d)",x:$(x),z:$(z)}
scoreboard players add $kept mt.tmp 1
