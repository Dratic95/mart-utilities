# mart:tick
# -----------------------------------------------------------------------------
# Runs every tick. Kept deliberately small: anything that can wait a second
# lives in mart:loop/second instead.
# -----------------------------------------------------------------------------

# Current game time; every timed feature compares against this.
execute store result score #now mt.tmp run time query gametime

# New players, and players whose name changed, have no id score yet.
execute as @a unless score @s mt.id = @s mt.id at @s run function mart:player/join
# Returning players (leave_game went up while they were away).
execute as @a[scores={mt.leave=1..}] at @s run function mart:player/rejoin

# Commands typed or clicked this tick.
function mart:trigger/poll

# Teleport warmups (only players currently warming up are selected).
execute as @a[scores={mt.warm=1..}] at @s run function mart_tp:warmup/tick

# Respawns (review fix, claims loop 2): a death respawn drops every attribute
# modifier, so the area lock and land limits must be applied again. Dead
# players are still @a but never @e, so @e finds them once they are back.
tag @a[scores={mt.cl_dead=1..}] add mt.cl_died
scoreboard players reset @a[scores={mt.cl_dead=1..}] mt.cl_dead
execute as @e[type=player,tag=mt.cl_died] run function mart:player/respawned

# Sudden arrivals (pearls, chorus, respawns, teleports) get their own area
# proximity check right away (stress fix), then the normal area tick.
execute if score #on.area mt.cfg matches 1 run function mart_area:near/sudden
# Before the area and land checks, so the pearl lock comes off in the same
# tick those checks see where the pearl landed (stress fix).
scoreboard players set $pgo mt.tmp 0
execute if score #on.area mt.cfg matches 1 run scoreboard players set $pgo mt.tmp 1
execute if score #on.claim mt.cfg matches 1 run scoreboard players set $pgo mt.tmp 1
execute if score $pgo mt.tmp matches 1 if score #pearl_any mt.tmp matches 1.. run function mart:player/pearl_guard
execute if score $pgo mt.tmp matches 1 unless score #pearl_any mt.tmp matches 1.. if entity @e[type=ender_pearl,limit=1] run function mart:player/pearl_guard
# Area protection: only runs while a player is near some area (#hot >= 1).
execute if score #hot mt.tmp matches 1.. if score #on.area mt.cfg matches 1 run function mart_area:enforce/tick

# Land claims: only players next to or on land where they have fewer rights.
# Must run after the area tick (it marks pass holders for this tick).
execute if score #on.claim mt.cfg matches 1 run function mart_claim:tick
# With land claims off nothing else clears the movement stats (the area and
# pearl checks above have read them by now; review fix).
execute unless score #on.claim mt.cfg matches 1 run scoreboard players reset @a[scores={mt.cl_pearl=1..}] mt.cl_pearl
execute unless score #on.claim mt.cfg matches 1 run scoreboard players reset @a[scores={mt.cl_chorus=1..}] mt.cl_chorus
