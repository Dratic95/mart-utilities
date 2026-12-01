# mart_tp:back/save_here
# Remembers @s's current spot as their /back location (called right before
# any teleport). Context: as the player.

data modify storage mart:tmp bkp set value {}
execute store result storage mart:tmp bkp.p int 1 run scoreboard players get @s mt.id
data modify storage mart:tmp pos set from entity @s Pos
data modify storage mart:tmp rot set from entity @s Rotation
data modify storage mart:tmp bkp.dim set from entity @s Dimension
data modify storage mart:tmp bkp.x set from storage mart:tmp pos[0]
data modify storage mart:tmp bkp.y set from storage mart:tmp pos[1]
data modify storage mart:tmp bkp.z set from storage mart:tmp pos[2]
data modify storage mart:tmp bkp.yaw set from storage mart:tmp rot[0]
data modify storage mart:tmp bkp.pitch set from storage mart:tmp rot[1]
execute store result storage mart:tmp bkp.bx int 1 run data get storage mart:tmp pos[0]
execute store result storage mart:tmp bkp.bz int 1 run data get storage mart:tmp pos[2]
function mart_tp:back/write with storage mart:tmp bkp
