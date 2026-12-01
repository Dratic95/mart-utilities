# Back to the last block column outside (tp centres whole numbers on the block).
data modify storage mart:tmp ko set value {}
execute store result storage mart:tmp ko.x int 1 run scoreboard players get @s mt.cl_ox
execute store result storage mart:tmp ko.y int 1 run scoreboard players get @s mt.cl_oy
execute store result storage mart:tmp ko.z int 1 run scoreboard players get @s mt.cl_oz
function mart_claim:enforce/keepout_tp with storage mart:tmp ko
scoreboard players set $kdone mt.tmp 1
# Used once: if that spot has since become land that keeps @s out too (the owner
# claimed it, or @s was kicked from the team), the next pass uses the nearest
# open edge instead of sending them back to it for 30 s (review fix, teams
# loop 1). Standing outside again saves a fresh spot.
scoreboard players set @s mt.cl_ot -100000000
