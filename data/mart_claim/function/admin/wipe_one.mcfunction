# Macro args: k, d, x, z.
# Stale list entries must not change the region counts (review fix, loop 2).
$execute unless data storage mart_claim:data chunks."$(k)" run return 0
$data remove storage mart_claim:data chunks."$(k)"
# Region index (see util/region_change)
$data modify storage mart:tmp rg set value {d:"$(d)"}
$scoreboard players set $rgx mt.tmp $(x)
$scoreboard players set $rgz mt.tmp $(z)
scoreboard players set $rgd mt.tmp -1
function mart_claim:util/region_change
