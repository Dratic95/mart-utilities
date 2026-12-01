# mart_claim:util/hot_state
# -----------------------------------------------------------------------------
# Tags @s mt.cl_hot when their limits can change from one tick to the next:
# next to land with fewer rights (mt.cl_fence), in a force window, on land
# where they have Use rights (the hand rule), or on limited land near an area
# (pass rights start and end at the area edge). Anyone else on limited land
# keeps the same limits until they change chunk, so once a second is enough.
# Review fix (performance, loop 1): every player on limited land used to be
# checked every tick; with four such players that cost ~0.45 ms per tick.
# -----------------------------------------------------------------------------

tag @s remove mt.cl_hot
execute if entity @s[tag=mt.cl_fence] run return run tag @s add mt.cl_hot
execute if score @s mt.cl_force matches 1.. run return run tag @s add mt.cl_hot
execute if score @s mt.cl_no matches 1 run return run tag @s add mt.cl_hot
execute if score @s mt.cl_p matches 2..3 run return run tag @s add mt.cl_hot
execute unless score @s mt.cl_p matches 5 if entity @s[tag=mt.near] run return run tag @s add mt.cl_hot
# Near a stall or kiosk on limited land: the entity exception starts and ends
# at 5 blocks, so check every tick there (review fix, loop 5).
execute unless score @s mt.cl_p matches 5 at @s if entity @e[type=interaction,tag=mt.hitbox,distance=..8] run tag @s add mt.cl_hot
