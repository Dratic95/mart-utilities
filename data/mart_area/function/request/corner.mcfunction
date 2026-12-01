# mart_area:request/corner
# Saves corner $n (1 or 2) of @s's area request at the block they stand on.
# Context: as/at the player.

data modify storage mart:tmp cr set value {}
execute store result storage mart:tmp cr.p int 1 run scoreboard players get @s mt.id
execute store result storage mart:tmp cr.n int 1 run scoreboard players get $n mt.tmp
data modify storage mart:tmp pos set from entity @s Pos
data modify storage mart:tmp cr.dim set from entity @s Dimension
execute store result storage mart:tmp cr.x int 1 run data get storage mart:tmp pos[0]
execute store result storage mart:tmp cr.z int 1 run data get storage mart:tmp pos[2]
function mart_area:request/corner_write with storage mart:tmp cr
tellraw @s ["",{"nbt":"prefix.area","storage":"mart:const","interpret":true},{"text":"Corner ","color":"gray"},{"score":{"name":"$n","objective":"mt.tmp"},"color":"white"},{"text":" set at ","color":"gray"},{"nbt":"cr.x","storage":"mart:tmp","color":"white"},{"text":", ","color":"gray"},{"nbt":"cr.z","storage":"mart:tmp","color":"white"},{"text":".","color":"gray"}]
function mart_area:request/summary
