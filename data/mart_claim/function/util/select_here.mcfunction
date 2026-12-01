# mart_claim:util/select_here
# Selects the chunk @s stands in (mt.cl_sx, sz, sd). Leaves pos/here's output.

function mart_claim:pos/here
scoreboard players operation @s mt.cl_sx = $cx mt.tmp
scoreboard players operation @s mt.cl_sz = $cz mt.tmp
scoreboard players operation @s mt.cl_sd = $dc mt.tmp
