# mart_claim:enforce/release
# Removes every claim modifier from @s and forgets the cached rights, so the
# next check starts clean. Safe to call at any time.

attribute @s minecraft:player.block_interaction_range modifier remove mart:claim_block
attribute @s minecraft:player.entity_interaction_range modifier remove mart:claim_entity
attribute @s minecraft:player.block_break_speed modifier remove mart:claim_break
scoreboard players set @s mt.cl_ab 5
scoreboard players set @s mt.cl_ae 3
scoreboard players set @s mt.cl_ak 1
scoreboard players reset @s mt.cl_cx
scoreboard players reset @s mt.cl_rev
scoreboard players reset @s mt.cl_bx
tag @s remove mt.cl_mod
tag @s remove mt.cl_fence
tag @s remove mt.cl_mixed
tag @s remove mt.cl_nearno
tag @s remove mt.cl_edge
tag @s remove mt.cl_hot
