# mart_claim:claim/area_check
# $ahit = the first area of another player whose box, grown by the lock
# strip, overlaps the selected chunk (0 if none). Pending requests count too.

scoreboard players operation $kx1 mt.tmp = @s mt.cl_sx
scoreboard players operation $kx1 mt.tmp *= #16 mt.const
scoreboard players operation $kx2 mt.tmp = $kx1 mt.tmp
scoreboard players add $kx2 mt.tmp 15
scoreboard players operation $kz1 mt.tmp = @s mt.cl_sz
scoreboard players operation $kz1 mt.tmp *= #16 mt.const
scoreboard players operation $kz2 mt.tmp = $kz1 mt.tmp
scoreboard players add $kz2 mt.tmp 15
data modify storage mart:tmp kd set value "minecraft:overworld"
execute if score @s mt.cl_sd matches 2 run data modify storage mart:tmp kd set value "minecraft:the_nether"
execute if score @s mt.cl_sd matches 3 run data modify storage mart:tmp kd set value "minecraft:the_end"
scoreboard players set $ahit mt.tmp 0
data modify storage mart:tmp ka set from storage mart_area:data areas
execute if data storage mart:tmp ka[0] run function mart_claim:claim/area_step
data remove storage mart:tmp ka
