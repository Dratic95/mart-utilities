# Macro args: d, x, z. Back to the land rules ($v and mart:tmp dne, the
# owner's defaults).
$execute store result storage mart_claim:data chunks."$(d).$(x).$(z)".v int 1 run scoreboard players get $v mt.tmp
$data modify storage mart_claim:data chunks."$(d).$(x).$(z)".ne set from storage mart:tmp dne
$data modify storage mart_claim:data chunks."$(d).$(x).$(z)".c set value 0b
