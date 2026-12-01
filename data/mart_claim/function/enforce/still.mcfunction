# mart_claim:enforce/still
# Sets $loc 0 when @s is still in the block column their fence was worked out
# for (mt.cl_bx/bz). One cached macro call is much cheaper than summoning a
# marker to read the position.

execute unless score @s mt.cl_bx = @s mt.cl_bx run return 0
execute store result storage mart:tmp sb.x int 1 run scoreboard players get @s mt.cl_bx
execute store result storage mart:tmp sb.z int 1 run scoreboard players get @s mt.cl_bz
scoreboard players set $still mt.tmp 0
execute store result score $still mt.tmp run function mart_claim:enforce/still_m with storage mart:tmp sb
execute if score $still mt.tmp matches 1 run scoreboard players set $loc mt.tmp 0
