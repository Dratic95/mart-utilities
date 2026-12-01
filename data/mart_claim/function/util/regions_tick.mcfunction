# One batch of the region rebuild; reschedules itself until all is counted.
scoreboard players set $rgb mt.tmp 0
function mart_claim:util/regions_work
execute if data storage mart_claim:data rebuild.rr[0] run return run schedule function mart_claim:util/regions_tick 1t replace
execute if data storage mart_claim:data rebuild.rl[0] run return run schedule function mart_claim:util/regions_tick 1t replace
data remove storage mart_claim:data rebuild
data modify storage mart_claim:data rv set value 1
