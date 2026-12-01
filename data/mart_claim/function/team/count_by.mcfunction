# $tjc = chunks of team tj.t claimed by tj.p (for the confirmation texts).
data modify storage mart:tmp dl set value []
function mart_claim:team/list_by with storage mart:tmp tj
# Only entries whose chunk is still the team's, so the number matches what
# leaving really unclaims (review fix, teams loop 3).
scoreboard players set $tjc mt.tmp 0
execute if data storage mart:tmp dl[0] run function mart_claim:team/count_by_step
