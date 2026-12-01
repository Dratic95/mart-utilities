# mart_claim:team/drop_step
# Unclaims each chunk in mart:tmp dl that still belongs to team tj.t (a stale
# entry that is gone or someone else's now is left alone).
# (Review fix, teams loop 1.)
data modify storage mart:tmp dl[0].t set from storage mart:tmp tj.t
function mart_claim:team/is_team_chunk with storage mart:tmp dl[0]
execute if score $tic mt.tmp matches 1 run function mart_claim:admin/wipe_one with storage mart:tmp dl[0]
execute if score $tic mt.tmp matches 1 run scoreboard players add $tdk mt.tmp 1
data remove storage mart:tmp dl[0]
execute if data storage mart:tmp dl[0] run function mart_claim:team/drop_step
