# mart_tp:home/set
# Saves @s's current position, rotation and dimension as home $slot.
# Context: as/at the player.

execute unless score $slot mt.tmp matches 1.. run return run function mart_tp:home/bad_slot
execute if score $slot mt.tmp > #tp.homes mt.cfg run return run function mart_tp:home/bad_slot
# Not on someone else's land unless you may use things there.
execute if score #on.claim mt.cfg matches 1 if function mart_claim:api/home_blocked run return 0

data modify storage mart:tmp h set value {}
execute store result storage mart:tmp h.p int 1 run scoreboard players get @s mt.id
execute store result storage mart:tmp h.n int 1 run scoreboard players get $slot mt.tmp
# Three NBT reads in total: Pos, Rotation, Dimension.
data modify storage mart:tmp pos set from entity @s Pos
data modify storage mart:tmp rot set from entity @s Rotation
data modify storage mart:tmp h.dim set from entity @s Dimension
data modify storage mart:tmp h.x set from storage mart:tmp pos[0]
data modify storage mart:tmp h.y set from storage mart:tmp pos[1]
data modify storage mart:tmp h.z set from storage mart:tmp pos[2]
data modify storage mart:tmp h.yaw set from storage mart:tmp rot[0]
data modify storage mart:tmp h.pitch set from storage mart:tmp rot[1]
execute store result storage mart:tmp h.bx int 1 run data get storage mart:tmp pos[0]
execute store result storage mart:tmp h.by int 1 run data get storage mart:tmp pos[1]
execute store result storage mart:tmp h.bz int 1 run data get storage mart:tmp pos[2]
function mart_tp:util/dim_name
data modify storage mart:tmp h.dn set from storage mart:tmp dn

function mart_tp:home/write with storage mart:tmp h
tellraw @s ["",{"nbt":"prefix.tp","storage":"mart:const","interpret":true},{"text":"Home ","color":"gray"},{"score":{"name":"$slot","objective":"mt.tmp"},"color":"yellow"},{"text":" saved at ","color":"gray"},{"nbt":"h.bx","storage":"mart:tmp","color":"white"},{"text":" "},{"nbt":"h.by","storage":"mart:tmp","color":"white"},{"text":" "},{"nbt":"h.bz","storage":"mart:tmp","color":"white"},{"text":" (","color":"gray"},{"nbt":"h.dn","storage":"mart:tmp","color":"gray"},{"text":").","color":"gray"}]
