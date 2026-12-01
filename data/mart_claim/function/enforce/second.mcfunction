# mart_claim:enforce/second
# Once-a-second check of a player who is not next to land with fewer rights.
# Hot players get their limits worked out every tick, so only the others are
# decided here. The hot state is refreshed first, because coming near an area
# (mt.near, set by mart_area once a second) can make a player hot without a
# change of chunk.

execute unless function mart_claim:enforce/locate run return 0
function mart_claim:util/hot_state
scoreboard players set $loc mt.tmp 1
execute unless entity @s[tag=mt.cl_hot] run function mart_claim:enforce/decide
