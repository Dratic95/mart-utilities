# Macro args: d, x, z. The chunk gets its own visitor rights $v.
$execute store result storage mart_claim:data chunks."$(d).$(x).$(z)".v int 1 run scoreboard players get $v mt.tmp
$data modify storage mart_claim:data chunks."$(d).$(x).$(z)".c set value 1b
