data modify storage mart:tmp dl[0].t set from storage mart:tmp tr.t
data modify storage mart:tmp dl[0].f set from storage mart:tmp tr.f
function mart_claim:admin/transfer_one with storage mart:tmp dl[0]
data remove storage mart:tmp dl[0]
execute if data storage mart:tmp dl[0] run function mart_claim:admin/transfer_step
