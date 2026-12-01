# One map row ($mr 0-6, north to south).
data modify storage mart:tmp mr set value []
scoreboard players operation $qz mt.tmp = @s mt.cl_mz
scoreboard players operation $qz mt.tmp += $mr mt.tmp
scoreboard players remove $qz mt.tmp 3
scoreboard players set $mc mt.tmp 0
function mart_claim:map/cell
tellraw @s ["",{"text":"    "},{"nbt":"mr[]","storage":"mart:tmp","interpret":true,"separator":""}]
scoreboard players add $mr mt.tmp 1
execute if score $mr mt.tmp matches ..6 run function mart_claim:map/row
