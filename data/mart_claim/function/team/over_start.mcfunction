# Macro args: t. Team t is over its pool ($n > $al): start the grace period
# unless one is running, and tell every member (offline ones on next join).
$execute if data storage mart_claim:data over[{t:$(t)}] run return 0
scoreboard players operation $ou mt.tmp = #now mt.tmp
scoreboard players operation $ou mt.tmp += #cl.grace mt.cfg
data modify storage mart:tmp oe set value {w:0b}
$data modify storage mart:tmp oe.t set value $(t)
execute store result storage mart:tmp oe.until int 1 run scoreboard players get $ou mt.tmp
data modify storage mart_claim:data over append from storage mart:tmp oe
data remove storage mart:tmp oe
# Notice 113: a = chunks over, b = hours.
scoreboard players operation $oa mt.tmp = $n mt.tmp
scoreboard players operation $oa mt.tmp -= $al mt.tmp
data modify storage mart:tmp ot set value {k:113}
$data modify storage mart:tmp ot.t set value $(t)
execute store result storage mart:tmp ot.a int 1 run scoreboard players get $oa mt.tmp
execute store result storage mart:tmp ot.b int 1 run scoreboard players get #cl.graceh mt.cfg
scoreboard players set $oq mt.tmp 1
function mart_claim:team/over_tell with storage mart:tmp ot
