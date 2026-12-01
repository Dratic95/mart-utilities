# mart_tp:back/on_death
# A player died: their death spot becomes their /back location. The game
# keeps it in LastDeathLocation {dimension, pos:[I;x,y,z]}, so nothing has to
# be tracked while they are alive. Context: as the player (alive or dead).

scoreboard players set @s mt.deaths 0
execute unless data entity @s LastDeathLocation run return 0
data modify storage mart:tmp ld set from entity @s LastDeathLocation
data modify storage mart:tmp bkp set value {yaw:0.0f,pitch:0.0f}
execute store result storage mart:tmp bkp.p int 1 run scoreboard players get @s mt.id
data modify storage mart:tmp bkp.dim set from storage mart:tmp ld.dimension
# Block corner -> block centre (x10 + 5, stored at x0.1 = +0.5), so you land
# in the middle of the block.
execute store result storage mart:tmp bkp.y double 1 run data get storage mart:tmp ld.pos[1]
execute store result score $c mt.tmp run data get storage mart:tmp ld.pos[0] 10
execute store result storage mart:tmp bkp.x double 0.1 run scoreboard players add $c mt.tmp 5
execute store result score $c mt.tmp run data get storage mart:tmp ld.pos[2] 10
execute store result storage mart:tmp bkp.z double 0.1 run scoreboard players add $c mt.tmp 5
# Review fix: a death below the world (the void) would send /back straight
# back into it. Mark such spots unsafe; vanilla floors are y -64 / 0 / 0.
execute store result score $dy mt.tmp run data get storage mart:tmp ld.pos[1]
execute if data storage mart:tmp ld{dimension:"minecraft:overworld"} if score $dy mt.tmp matches ..-65 run data modify storage mart:tmp bkp.unsafe set value 1b
execute if data storage mart:tmp ld{dimension:"minecraft:the_nether"} if score $dy mt.tmp matches ..-1 run data modify storage mart:tmp bkp.unsafe set value 1b
execute if data storage mart:tmp ld{dimension:"minecraft:the_end"} if score $dy mt.tmp matches ..-1 run data modify storage mart:tmp bkp.unsafe set value 1b
data modify storage mart:tmp bkp.bx set from storage mart:tmp ld.pos[0]
data modify storage mart:tmp bkp.bz set from storage mart:tmp ld.pos[2]
function mart_tp:back/write with storage mart:tmp bkp
tellraw @s ["",{"nbt":"prefix.tp","storage":"mart:const","interpret":true},{"text":"You can return to where you died with ","color":"gray"},{"text":"/trigger back","color":"yellow","clickEvent":{"action":"run_command","value":"/trigger back"},"hoverEvent":{"action":"show_text","contents":"Teleport to your death spot"}},{"text":".","color":"gray"}]
