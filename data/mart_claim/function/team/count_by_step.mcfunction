# One entry of mart:tmp dl (team/count_by): counts it in $tjc if still the team's.
data modify storage mart:tmp dl[0].t set from storage mart:tmp tj.t
function mart_claim:team/is_team_chunk with storage mart:tmp dl[0]
execute if score $tic mt.tmp matches 1 run scoreboard players add $tjc mt.tmp 1
data remove storage mart:tmp dl[0]
execute if data storage mart:tmp dl[0] run function mart_claim:team/count_by_step
