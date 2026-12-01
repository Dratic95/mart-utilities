# Macro args: t, until, w. One team in its grace period whose time is up or
# within its last hour (team/over_tick_step decides; w is read from the copy).
data modify storage mart:tmp oc set value {}
$data modify storage mart:tmp oc.t set value $(t)
function mart_claim:team/over_exists with storage mart:tmp oc
execute if score $oex mt.tmp matches 0 run return run function mart_claim:team/over_clear with storage mart:tmp oc
$scoreboard players set $own mt.tmp $(t)
function mart_claim:util/stats
execute unless score $n mt.tmp > $al mt.tmp run return run function mart_claim:team/over_clear with storage mart:tmp oc
$scoreboard players set $ou mt.tmp $(until)
execute unless score $ou mt.tmp > #now mt.tmp run return run function mart_claim:team/over_trim with storage mart:tmp oc
# Rare (reminder or expiry only), so the live-list filter is fine here.
$execute if data storage mart_claim:data over[{t:$(t),w:1b}] run return 0
scoreboard players operation $ou mt.tmp -= #now mt.tmp
execute if score $ou mt.tmp matches 72001.. run return 0
$data modify storage mart_claim:data over[{t:$(t)}].w set value 1b
data modify storage mart:tmp ot set value {k:115,a:0,b:0}
$data modify storage mart:tmp ot.t set value $(t)
scoreboard players set $oq mt.tmp 0
function mart_claim:team/over_tell with storage mart:tmp ot
