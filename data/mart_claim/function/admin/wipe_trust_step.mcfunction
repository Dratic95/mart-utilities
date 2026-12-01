data modify storage mart:tmp tl[0].o set from storage mart:tmp tr.f
function mart_claim:trust/unwrite with storage mart:tmp tl[0]
data remove storage mart:tmp tl[0]
execute if data storage mart:tmp tl[0] run function mart_claim:admin/wipe_trust_step
