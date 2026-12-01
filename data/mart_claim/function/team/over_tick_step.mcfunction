# One entry of mart:tmp ol for team/over_tick: only times are compared here
# (stress fix, scale N5); the full check (team/over_one) runs once the time is
# up, or once when it enters its last hour for the reminder.
execute store result score $ou mt.tmp run data get storage mart:tmp ol[0].until
scoreboard players operation $ou mt.tmp -= #now mt.tmp
execute store result score $ow mt.tmp run data get storage mart:tmp ol[0].w
scoreboard players set $odo mt.tmp 0
execute if score $ou mt.tmp matches ..0 run scoreboard players set $odo mt.tmp 1
# The one-hour reminder only when the grace period is longer than an hour.
execute if score #cl.graceh mt.cfg matches 2.. if score $ou mt.tmp matches 1..72000 if score $ow mt.tmp matches 0 run scoreboard players set $odo mt.tmp 1
execute if score $odo mt.tmp matches 1 run function mart_claim:team/over_one with storage mart:tmp ol[0]
data remove storage mart:tmp ol[0]
execute if data storage mart:tmp ol[0] run function mart_claim:team/over_tick_step
