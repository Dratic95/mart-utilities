# One chunk of a member at disband: back to them while their allowance lasts.
data modify storage mart:tmp dl[0].p set from storage mart:tmp tdm[0].p
data modify storage mart:tmp dl[0].t set from storage mart:tmp td.t
# Stale entries (the chunk is gone or no longer the team's) are skipped.
# (Review fix, teams loop 1.)
function mart_claim:team/is_team_chunk with storage mart:tmp dl[0]
execute if score $tic mt.tmp matches 0 run return run function mart_claim:team/disband_next
# Decide once: disband_keep raises $kept, so testing again after it made the
# chunk that filled the allowance both kept and wiped (stress fix, scale N1).
scoreboard players set $dk mt.tmp 0
execute if score $kept mt.tmp < $al mt.tmp run scoreboard players set $dk mt.tmp 1
execute if score $dk mt.tmp matches 1 run function mart_claim:team/disband_keep with storage mart:tmp dl[0]
execute if score $dk mt.tmp matches 0 run function mart_claim:team/disband_lose with storage mart:tmp dl[0]
data remove storage mart:tmp dl[0]
execute if data storage mart:tmp dl[0] run function mart_claim:team/disband_chunk
