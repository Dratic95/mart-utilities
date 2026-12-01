# mart_tp:spawn/set
# -----------------------------------------------------------------------------
# OP: stand on the spawn point and run /function mart_tp:spawn/set
# A datapack can't read the world spawn, so the admin sets it once here.
# In the Overworld this also moves the vanilla world spawn to the same spot,
# so first joins and bed-less respawns match /trigger spawn.
# Context: as the op player.
# -----------------------------------------------------------------------------

execute unless entity @s[type=player] run return fail
data modify storage mart:tmp w set value {}
data modify storage mart:tmp pos set from entity @s Pos
data modify storage mart:tmp rot set from entity @s Rotation
data modify storage mart:tmp w.dim set from entity @s Dimension
data modify storage mart:tmp w.x set from storage mart:tmp pos[0]
data modify storage mart:tmp w.y set from storage mart:tmp pos[1]
data modify storage mart:tmp w.z set from storage mart:tmp pos[2]
data modify storage mart:tmp w.yaw set from storage mart:tmp rot[0]
data modify storage mart:tmp w.pitch set from storage mart:tmp rot[1]
execute store result storage mart:tmp w.bx int 1 run data get storage mart:tmp pos[0]
execute store result storage mart:tmp w.by int 1 run data get storage mart:tmp pos[1]
execute store result storage mart:tmp w.bz int 1 run data get storage mart:tmp pos[2]
data modify storage mart_tp:data spawn set from storage mart:tmp w

execute if dimension minecraft:overworld run setworldspawn ~ ~ ~ ~
tellraw @s ["",{"nbt":"prefix.tp","storage":"mart:const","interpret":true},{"text":"Spawn set to ","color":"gray"},{"nbt":"w.bx","storage":"mart:tmp","color":"white"},{"text":" "},{"nbt":"w.by","storage":"mart:tmp","color":"white"},{"text":" "},{"nbt":"w.bz","storage":"mart:tmp","color":"white"},{"text":".","color":"gray"}]
