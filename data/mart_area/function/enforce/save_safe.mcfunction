data modify storage mart:tmp sp set from entity @s Pos
execute store result score @s mt.sx run data get storage mart:tmp sp[0] 100
execute store result score @s mt.sy run data get storage mart:tmp sp[1] 100
execute store result score @s mt.sz run data get storage mart:tmp sp[2] 100
function mart_area:util/dim_code
scoreboard players operation @s mt.sdim = $dc mt.tmp
