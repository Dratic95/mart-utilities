# @s is alive again after dying: check every tick for 3 seconds.
# Review fix (loop 1): a death respawn copies attribute base values only, so
# every claim modifier is gone while the cached state still listed them and
# nothing was re-applied. Forget the cache so the limits are applied again.
function mart_claim:enforce/release
# (mart:player/respawned already dropped the area lock tag and mt.cl_died.)
scoreboard players set @s mt.cl_force 60
tag @s add mt.cl_hot
