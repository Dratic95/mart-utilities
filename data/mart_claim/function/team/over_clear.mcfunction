# Macro args: t. Team t is back within its pool (or gone): end the grace
# period and tell online members (nothing to say to anyone offline).
$execute unless data storage mart_claim:data over[{t:$(t)}] run return 0
$data remove storage mart_claim:data over[{t:$(t)}]
$execute unless data storage mart_claim:data teams."$(t)" run return 0
data modify storage mart:tmp ot set value {k:114,a:0,b:0}
$data modify storage mart:tmp ot.t set value $(t)
scoreboard players set $oq mt.tmp 0
function mart_claim:team/over_tell with storage mart:tmp ot
