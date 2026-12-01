# mart_claim:tick
# -----------------------------------------------------------------------------
# Every tick, but only for players tagged mt.cl_hot: next to or on land where
# they have fewer rights, or in a short window after moving in one go (pearls
# and chorus fruit here, teleports via api/refresh, respawns in second).
# Runs after mart_area's tick, which leaves mt.cl_inpass on pass holders.
# TNT is watched here too, every tick (review fix, loop 1).
# -----------------------------------------------------------------------------

execute as @a[scores={mt.cl_pearl=1..}] run function mart_claim:util/moved
execute as @a[scores={mt.cl_chorus=1..}] run function mart_claim:util/moved
# ...and for as long as the pearl flies (stasis chambers, long throws; loop 5).
execute as @e[type=ender_pearl] on origin if entity @s[type=player] run function mart_claim:util/moved
# Respawns are handled in mart:tick (mart:player/respawned) for both modules.
# Primed TNT can have a fuse of half a second (set off by another blast).
execute as @e[type=tnt] at @s if function mart_claim:guard/protected run function mart_claim:guard/defuse_tnt
execute as @e[type=tnt_minecart] at @s if function mart_claim:guard/protected unless entity @s[nbt={TNTFuse:-1}] run function mart_claim:guard/defuse_tnt
# @e skips dead players (review fix, loop 2): limits put on a dead player
# would be wiped by the respawn while the cache says they are applied.
execute as @e[type=player,tag=mt.cl_hot,gamemode=!creative,gamemode=!spectator,tag=!mt.bypass] at @s run function mart_claim:enforce/tick
tag @a[tag=mt.cl_inpass] remove mt.cl_inpass

# Border particles every 10 ticks, only while someone is looking at them.
scoreboard players add #view_t mt.tmp 1
execute if score #view_t mt.tmp matches 10.. run function mart_claim:view/tick
