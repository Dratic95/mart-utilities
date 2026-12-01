# mart_claim:team/over_trim
# Macro args: t. Time is up and team t still has more land than its pool
# ($n > $al from util/stats): unclaims its newest chunks (the end of its chunk
# list) until it fits, ends the grace period and tells every member.

scoreboard players operation $cut mt.tmp = $n mt.tmp
scoreboard players operation $cut mt.tmp -= $al mt.tmp
scoreboard players set $otk mt.tmp 0
data modify storage mart:tmp otr set value {}
$data modify storage mart:tmp otr.t set value $(t)
$execute if data storage mart_claim:data owners."$(t)".c[0] run function mart_claim:team/over_trim_step with storage mart:tmp otr
# over_trim_step keeps the count right as it goes.
$data remove storage mart_claim:data over[{t:$(t)}]
data remove storage mart:tmp otr
execute if data storage mart_claim:data rebuild run function mart_claim:util/regions_rebuild
function mart_claim:util/bump
data modify storage mart:tmp ot set value {k:112,b:0}
$data modify storage mart:tmp ot.t set value $(t)
execute store result storage mart:tmp ot.a int 1 run scoreboard players get $otk mt.tmp
scoreboard players set $oq mt.tmp 1
function mart_claim:team/over_tell with storage mart:tmp ot
