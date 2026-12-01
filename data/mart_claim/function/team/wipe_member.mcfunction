# mart_claim:team/wipe_member
# admin/wipe on a team member: unclaims the team chunks they claimed, like
# leaving, but they stay in the team. Input: $pid, $wtm (their team). Adds
# the chunks to $count.
data modify storage mart:tmp tj set value {}
execute store result storage mart:tmp tj.t int 1 run scoreboard players get $wtm mt.tmp
execute store result storage mart:tmp tj.p int 1 run scoreboard players get $pid mt.tmp
data modify storage mart:tmp dl set value []
function mart_claim:team/list_by with storage mart:tmp tj
execute store result score $tjl mt.tmp run data get storage mart:tmp dl
scoreboard players set $tdk mt.tmp 0
execute if data storage mart:tmp dl[0] run function mart_claim:team/drop_step
scoreboard players operation $tjc mt.tmp = $tdk mt.tmp
scoreboard players operation $count mt.tmp += $tjc mt.tmp
function mart_claim:team/leave_counts with storage mart:tmp tj
execute store result score $own mt.tmp run data get storage mart:tmp tj.t
function mart_claim:team/over_check
