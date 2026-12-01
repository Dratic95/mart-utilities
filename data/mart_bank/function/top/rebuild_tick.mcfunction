# mart_bank:top/rebuild_tick
# One batch of the top-10 recount: at most 300 players (each costs up to ~80
# commands when it enters the list), then either reschedules or finishes.
# Works on mart_bank:data topb in place (review fix: no list copy each tick).

execute unless data storage mart_bank:data topb run return 0
scoreboard players set $btn mt.tmp 300
execute if data storage mart_bank:data topb.list[0] run function mart_bank:top/step
execute if data storage mart_bank:data topb.list[0] run return run schedule function mart_bank:top/rebuild_tick 1t replace
function mart_bank:top/rebuild_done
