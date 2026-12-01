# mart_claim:lookup/setup
# Prepares chunk lookups for viewer $cme in dimension $dc: mart:tmp rq {d, me}
# and the viewer's trust map in mart:tmp tb. Returns 0 for dimensions where
# nothing can be claimed.

execute unless score $dc mt.tmp matches 1..3 run return 0
data modify storage mart:tmp rq set value {d:"o"}
execute if score $dc mt.tmp matches 2 run data modify storage mart:tmp rq.d set value "n"
execute if score $dc mt.tmp matches 3 run data modify storage mart:tmp rq.d set value "e"
execute store result storage mart:tmp rq.me int 1 run scoreboard players get $cme mt.tmp
function mart_claim:lookup/my_trust with storage mart:tmp rq
return 1
