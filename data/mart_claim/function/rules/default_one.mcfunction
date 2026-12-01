# Macro args: k. Chunks with their own rules keep them; the others get the
# land's visitor rights ($v) and entry rule (mart:tmp dne).
$execute if data storage mart_claim:data chunks."$(k)"{c:0b} store result storage mart_claim:data chunks."$(k)".v int 1 run scoreboard players get $v mt.tmp
$execute if data storage mart_claim:data chunks."$(k)"{c:0b} run data modify storage mart_claim:data chunks."$(k)".ne set from storage mart:tmp dne
