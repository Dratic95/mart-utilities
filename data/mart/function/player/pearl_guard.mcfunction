# mart:player/pearl_guard
# -----------------------------------------------------------------------------
# A player whose ender pearl was thrown in the last 3 seconds and is still in
# flight has block and entity reach and mining speed x0 (modifier mart:pearl_lock), so nothing
# can be broken or used in the tick they land, before the area and land checks
# have seen the new spot. Pearls kept in stasis longer than that don't count,
# so pearl-chamber owners aren't locked for ever. Runs early in mart:tick while
# any pearl exists or a lock is still on (#pearl_any).
# -----------------------------------------------------------------------------

# Fresh throws (the stat the land module also reads; reset by it later this tick).
scoreboard players set @a[scores={mt.cl_pearl=1..}] mt.pl_win 60
scoreboard players remove @a[scores={mt.pl_win=1..}] mt.pl_win 1
tag @a[tag=mt.pl_fly] remove mt.pl_fly
execute as @e[type=ender_pearl] on origin if entity @s[type=player,scores={mt.pl_win=1..}] run tag @s add mt.pl_fly
execute as @a[tag=mt.pl_fly,tag=!mt.pl_lock,gamemode=!creative,gamemode=!spectator,tag=!mt.bypass] run function mart:player/pearl_lock
execute as @a[tag=mt.pl_lock,tag=!mt.pl_fly] run function mart:player/pearl_unlock
execute store result score #pearl_any mt.tmp if entity @a[tag=mt.pl_lock]
