# Macro args: k, d, x, z. Counts the chunk if it still exists.
# Only if the chunk really belongs to the owner whose list named it.
$execute unless data storage mart_claim:data chunks."$(k)"{o:$(o)} run return 0
$data modify storage mart:tmp rg set value {d:"$(d)"}
$scoreboard players set $rgx mt.tmp $(x)
$scoreboard players set $rgz mt.tmp $(z)
scoreboard players set $rgd mt.tmp 1
function mart_claim:util/region_change
