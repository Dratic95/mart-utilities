# Macro args: t. Drops the last entry of team t's chunk list, unclaiming the
# chunk if it is still the team's, and lowers the team's count with it, so a
# trim cut short leaves consistent data. Every entry counts against $cut
# (review fix: stale entries are part of n too).
$data modify storage mart:tmp oe set from storage mart_claim:data owners."$(t)".c[-1]
$data modify storage mart:tmp oe.t set value $(t)
function mart_claim:team/is_team_chunk with storage mart:tmp oe
execute if score $tic mt.tmp matches 1 run function mart_claim:admin/wipe_one with storage mart:tmp oe
execute if score $tic mt.tmp matches 1 run scoreboard players add $otk mt.tmp 1
scoreboard players remove $cut mt.tmp 1
$data remove storage mart_claim:data owners."$(t)".c[-1]
$execute store result score $cn mt.tmp run data get storage mart_claim:data owners."$(t)".n
scoreboard players remove $cn mt.tmp 1
execute if score $cn mt.tmp matches ..-1 run scoreboard players set $cn mt.tmp 0
$execute store result storage mart_claim:data owners."$(t)".n int 1 run scoreboard players get $cn mt.tmp
data remove storage mart:tmp oe
$execute if score $cut mt.tmp matches 1.. if data storage mart_claim:data owners."$(t)".c[0] run function mart_claim:team/over_trim_step {t:$(t)}
