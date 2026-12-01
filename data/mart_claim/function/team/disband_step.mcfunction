data modify storage mart:tmp tdm[0].t set from storage mart:tmp td.t
data modify storage mart:tmp tdm[0].o set from storage mart:tmp tdm[0].p
function mart_claim:team/disband_member with storage mart:tmp tdm[0]
data remove storage mart:tmp tdm[0]
execute if data storage mart:tmp tdm[0] run function mart_claim:team/disband_step
