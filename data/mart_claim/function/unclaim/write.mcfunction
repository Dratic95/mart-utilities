# mart_claim:unclaim/write
# Macro args: d, x, z (the chunk), o (its owner). Removes the chunk record and
# its entry in the owner's list.

$execute unless data storage mart_claim:data chunks."$(d).$(x).$(z)" run return 0
$data remove storage mart_claim:data chunks."$(d).$(x).$(z)"
$data remove storage mart_claim:data owners."$(o)".c[{k:"$(d).$(x).$(z)"}]
$execute store result score $cn mt.tmp run data get storage mart_claim:data owners."$(o)".n
scoreboard players remove $cn mt.tmp 1
execute if score $cn mt.tmp matches ..-1 run scoreboard players set $cn mt.tmp 0
$execute store result storage mart_claim:data owners."$(o)".n int 1 run scoreboard players get $cn mt.tmp
# Region index (see util/region_change)
$data modify storage mart:tmp rg set value {d:"$(d)"}
$scoreboard players set $rgx mt.tmp $(x)
$scoreboard players set $rgz mt.tmp $(z)
scoreboard players set $rgd mt.tmp -1
function mart_claim:util/region_change
# A rebuild in progress works from copies of the chunk lists: start it again
# so this change is counted (review fix, loop 5).
execute if data storage mart_claim:data rebuild run function mart_claim:util/regions_rebuild
# A team chunk gone may end the team's grace period.
$scoreboard players set $own mt.tmp $(o)
execute if score $own mt.tmp matches 1000001.. run function mart_claim:team/over_check
