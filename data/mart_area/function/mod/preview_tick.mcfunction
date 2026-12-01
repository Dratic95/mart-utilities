# Once a second while previewing: draws the outline (same dimension only).
# Context: as/at the moderator.

scoreboard players remove @s mt.preview 1
scoreboard players operation $aid mt.tmp = @s mt.prev_id
scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_area:util/load
execute if score $ok mt.tmp matches 0 run return run scoreboard players reset @s mt.preview
data modify storage mart:tmp qd set from storage mart:tmp ar.dim
execute store success score $diff mt.tmp run data modify storage mart:tmp qd set from entity @s Dimension
execute if score $diff mt.tmp matches 1 run return 0
data modify storage mart:tmp po set value {}
data modify storage mart:tmp po.x1 set from storage mart:tmp ar.x1
data modify storage mart:tmp po.z1 set from storage mart:tmp ar.z1
execute store result score $c mt.tmp run data get storage mart:tmp ar.x2
execute store result storage mart:tmp po.x2 int 1 run scoreboard players add $c mt.tmp 1
execute store result score $c mt.tmp run data get storage mart:tmp ar.z2
execute store result storage mart:tmp po.z2 int 1 run scoreboard players add $c mt.tmp 1
execute store result score $c mt.tmp run data get storage mart:tmp ar.x1
execute store result score $b mt.tmp run data get storage mart:tmp po.x2
scoreboard players operation $c mt.tmp += $b mt.tmp
execute store result storage mart:tmp po.mx int 1 run scoreboard players operation $c mt.tmp /= #2 mt.const
execute store result score $c mt.tmp run data get storage mart:tmp ar.z1
execute store result score $b mt.tmp run data get storage mart:tmp po.z2
scoreboard players operation $c mt.tmp += $b mt.tmp
execute store result storage mart:tmp po.mz int 1 run scoreboard players operation $c mt.tmp /= #2 mt.const
function mart_area:mod/preview_draw with storage mart:tmp po
