# mart_claim:reset_player
# Join/rejoin: attribute modifiers are saved with the player, so whatever they
# had when they left is removed, then they are checked at once.

function mart_claim:enforce/release
scoreboard players reset @s mt.cl_as
scoreboard players reset @s mt.cl_mx
scoreboard players reset @s mt.cl_mz
scoreboard players reset @s mt.cl_md
scoreboard players reset @s mt.cl_sx
scoreboard players reset @s mt.cl_sz
scoreboard players reset @s mt.cl_sd
scoreboard players reset @s mt.cl_view
# mt.cl_died is kept on purpose: someone who logged out on the death screen
# still has to be handled when they respawn (review fix, loop 2).
function mart_claim:team/sync
scoreboard players set @s mt.cl_force 40
tag @s add mt.cl_hot
