data modify storage mart_claim:data rebuild.rl[0].o set from storage mart_claim:data rebuild.ro
function mart_claim:util/regions_chunk with storage mart_claim:data rebuild.rl[0]
data remove storage mart_claim:data rebuild.rl[0]
scoreboard players add $rgb mt.tmp 1
