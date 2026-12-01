data modify storage mart:tmp dl[0].t set from storage mart:tmp tj.t
data modify storage mart:tmp dl[0].p set from storage mart:tmp tj.p
function mart_claim:team/join_one with storage mart:tmp dl[0]
data remove storage mart:tmp dl[0]
execute if data storage mart:tmp dl[0] run function mart_claim:team/join_step
