# mart_claim:ring/wild
# Nothing around @s is claimed (or it can't be, in this dimension): full
# rights all around, no edges, nothing that keeps them out.

scoreboard players set @s mt.cl_p 5
scoreboard players set @s mt.cl_o -1
scoreboard players set @s mt.cl_no 0
scoreboard players set @s mt.cl_nd 0
scoreboard players set @s mt.cl_eg 0
scoreboard players set @s mt.cl_n 0
scoreboard players set @s mt.cl_s 0
scoreboard players set @s mt.cl_e 0
scoreboard players set @s mt.cl_w 0
scoreboard players set @s mt.cl_ne 0
scoreboard players set @s mt.cl_nw 0
scoreboard players set @s mt.cl_se 0
scoreboard players set @s mt.cl_sw 0
tag @s remove mt.cl_fence
tag @s remove mt.cl_mixed
tag @s remove mt.cl_nearno
tag @s remove mt.cl_edge
function mart_claim:util/hot_state
execute if score $known mt.tmp matches 1 unless score $old mt.tmp matches -1 run function mart_claim:ring/announce
