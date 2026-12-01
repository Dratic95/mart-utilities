# mart_area:near/sudden
# -----------------------------------------------------------------------------
# Players who can arrive somewhere without walking get their own proximity
# check every tick for 3 seconds, so a pearl or a respawn into a private area
# is locked and ejected at once instead of up to a second later (stress fix).
# Starts the window on: a pearl thrown or landing, chorus fruit, a respawn,
# joining, and a dimension change (mart_claim:util/dim_changed, from the
# advancement mart:changed_dimension; end gateways go through util/gateway).
# Pack teleports never land in an area without access (api/blocked_dest).
# Runs every tick, before enforce/tick.
# A landing is seen as "fewer of your pearls in flight than last tick", so a
# pearl parked in a stasis chamber doesn't keep the window open for ever.
# -----------------------------------------------------------------------------

execute as @a[scores={mt.cl_pearl=1..}] run scoreboard players set @s mt.a_force 60
execute as @a[scores={mt.cl_chorus=1..}] run scoreboard players set @s mt.a_force 60
# Pearl landings: fewer of your pearls in flight than last tick. Skipped when no
# pearl exists and none did last tick.
execute if entity @a[scores={mt.a_pc=1..},limit=1] run function mart_area:near/pearl_count
execute unless entity @a[scores={mt.a_pc=1..},limit=1] if entity @e[type=ender_pearl,limit=1] run function mart_area:near/pearl_count
scoreboard players set @a[tag=mt.cl_died] mt.a_force 60

execute unless entity @a[scores={mt.a_force=1..},limit=1] run return 0
scoreboard players remove @a[scores={mt.a_force=1..}] mt.a_force 1
execute unless data storage mart_area:data index[0] run return 0
# Review fix: also players already near some area. mt.near only says they were
# near one of them at the last pass, and near/now only adds areas not on the
# hot list yet, so a pearl from beside one area into another is caught too.
execute as @e[type=player,scores={mt.a_force=1..},tag=!mt.bypass] at @s run function mart_area:near/now
