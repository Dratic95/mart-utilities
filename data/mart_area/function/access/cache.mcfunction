# mart_area:access/cache
# Works out @s's access to area id once and caches it until the next second
# (mt.ok_area / mt.no_area are cleared by mart_area:near/second).
# Macro args: id.

data modify storage mart:tmp acq set value {}
$data modify storage mart:tmp acq.id set value $(id)
execute store result storage mart:tmp acq.p int 1 run scoreboard players get @s mt.id
scoreboard players set $acc mt.tmp 0
execute store result score $acc mt.tmp run function mart_area:access/check with storage mart:tmp acq
$execute if score $acc mt.tmp matches 1 run scoreboard players set @s mt.ok_area $(id)
$execute if score $acc mt.tmp matches 0 run scoreboard players set @s mt.no_area $(id)
# Remember the pass end so a warning can be shown a minute before it runs out.
$execute if score $acc mt.tmp matches 1 if score $pu mt.tmp matches 1.. run scoreboard players set @s mt.pu_area $(id)
execute if score $acc mt.tmp matches 1 if score $pu mt.tmp matches 1.. run scoreboard players operation @s mt.pu = $pu mt.tmp
