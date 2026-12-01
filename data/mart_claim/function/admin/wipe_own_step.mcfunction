# mart_claim:admin/wipe_own_step
# admin/wipe: unclaims each chunk in mart:tmp dl that still belongs to tr.f and
# counts it in $count.
data modify storage mart:tmp dl[0].t set from storage mart:tmp tr.f
function mart_claim:team/is_team_chunk with storage mart:tmp dl[0]
execute if score $tic mt.tmp matches 1 run function mart_claim:admin/wipe_one with storage mart:tmp dl[0]
execute if score $tic mt.tmp matches 1 run scoreboard players add $count mt.tmp 1
data remove storage mart:tmp dl[0]
execute if data storage mart:tmp dl[0] run function mart_claim:admin/wipe_own_step
