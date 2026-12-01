# mart_claim:border/draw
# Once a second: the edges of @s's chunk that border land of another owner,
# at their feet height, seen only by them (mt.cl_eg, set in ring/build).
data modify storage mart:tmp bo set value {}
execute store result storage mart:tmp bo.x int 16 run scoreboard players get @s mt.cl_cx
execute store result storage mart:tmp bo.z int 16 run scoreboard players get @s mt.cl_cz
scoreboard players operation $eg mt.tmp = @s mt.cl_eg
function mart_claim:border/draw_m with storage mart:tmp bo
