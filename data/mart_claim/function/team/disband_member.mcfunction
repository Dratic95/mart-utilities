# mart_claim:team/disband_member
# Macro args: t, p, o (= p). Gives p back their chunks of team t, up to their
# own allowance.

$scoreboard players set $own mt.tmp $(p)
function mart_claim:util/stats
scoreboard players set $lost mt.tmp 0
$function mart_claim:util/owner_init {o:$(p)}
# Start from land they already hold on their own, so their count stays right
# and the allowance is not exceeded (review fix, teams loop 1).
$execute store result score $kept mt.tmp run data get storage mart_claim:data owners."$(p)".n
scoreboard players operation $kbase mt.tmp = $kept mt.tmp
$function mart_claim:util/owner_rules {o:$(p)}
data modify storage mart:tmp dne set value 0b
$function mart_claim:team/owner_ne {o:$(p)}
data modify storage mart:tmp dl set value []
$data modify storage mart:tmp dl append from storage mart_claim:data owners."$(t)".c[{by:$(p)}]
execute if data storage mart:tmp dl[0] run function mart_claim:team/disband_chunk
$execute store result storage mart_claim:data owners."$(p)".n int 1 run scoreboard players get $kept mt.tmp
$data remove storage mart_claim:data pt."$(p)"
$scoreboard players set $tjp mt.tmp $(p)
function mart_claim:team/sync_id
# Tell them. The leader who clicked gets a message of their own (review fix,
# teams loop 1: they were told twice).
execute if score $tjp mt.tmp = $dme mt.tmp run return 0
data modify storage mart:tmp nt set value {k:111}
$data modify storage mart:tmp nt.p set value $(p)
# Only the chunks that came back from the team ($kept also holds their own).
scoreboard players operation $kept mt.tmp -= $kbase mt.tmp
execute store result storage mart:tmp nt.a int 1 run scoreboard players get $kept mt.tmp
execute store result storage mart:tmp nt.b int 1 run scoreboard players get $lost mt.tmp
scoreboard players set $kon mt.tmp 0
execute as @a if score @s mt.id = $tjp mt.tmp run scoreboard players set $kon mt.tmp 1
execute as @a if score @s mt.id = $tjp mt.tmp run function mart_claim:notice/show with storage mart:tmp nt
execute if score $kon mt.tmp matches 0 run function mart:player/queue_notice with storage mart:tmp nt
