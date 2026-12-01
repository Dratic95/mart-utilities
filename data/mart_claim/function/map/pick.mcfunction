# mart_claim:map/pick
# A map square was clicked ($arg 0-48, row * 7 + column): select that chunk.

execute unless score $arg mt.tmp matches 0..48 run return run function mart:util/stale
execute unless score @s mt.cl_md matches 1..3 run return run function mart:util/stale
scoreboard players operation $row mt.tmp = $arg mt.tmp
scoreboard players operation $row mt.tmp /= #7 mt.const
scoreboard players operation $col mt.tmp = $arg mt.tmp
scoreboard players operation $col mt.tmp %= #7 mt.const
scoreboard players operation @s mt.cl_sx = @s mt.cl_mx
scoreboard players operation @s mt.cl_sx += $col mt.tmp
scoreboard players remove @s mt.cl_sx 3
scoreboard players operation @s mt.cl_sz = @s mt.cl_mz
scoreboard players operation @s mt.cl_sz += $row mt.tmp
scoreboard players remove @s mt.cl_sz 3
scoreboard players operation @s mt.cl_sd = @s mt.cl_md
function mart_claim:panel/show
