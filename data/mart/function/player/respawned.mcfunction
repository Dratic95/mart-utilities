# mart:player/respawned
# @s is alive again after dying. A death respawn copies attribute base values
# only, so every modifier the pack set is gone: drop the area lock tag (the
# area module locks again if needed) and let land claims re-apply theirs.
# Context: as the player (selected with @e, so never while still dead).

tag @s remove mt.cl_died
function mart_area:lock/release
# A respawn point can be inside an area: per-tick area check for 3 s (review fix).
scoreboard players set @s mt.a_force 60
tag @s remove mt.near
function mart_claim:util/respawned
