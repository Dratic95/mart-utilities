execute store result score $b mt.tmp run data get storage mart:tmp qs[0].nx
execute if score $qx mt.tmp < $b mt.tmp run return 0
execute store result score $c mt.tmp run data get storage mart:tmp qs[0].nw
scoreboard players operation $b mt.tmp += $c mt.tmp
execute if score $qx mt.tmp > $b mt.tmp run return 0
execute store result score $b mt.tmp run data get storage mart:tmp qs[0].nz
execute if score $qz mt.tmp < $b mt.tmp run return 0
execute store result score $c mt.tmp run data get storage mart:tmp qs[0].nd
scoreboard players operation $b mt.tmp += $c mt.tmp
execute if score $qz mt.tmp > $b mt.tmp run return 0
data modify storage mart:tmp line set value {}
data modify storage mart:tmp line.id set from storage mart:tmp qs[0].id
execute store result score $c mt.tmp run data get storage mart:tmp qs[0].id
scoreboard players add $c mt.tmp 41000000
execute store result storage mart:tmp line.code int 1 run scoreboard players get $c mt.tmp
function mart_area:menu_near_owner with storage mart:tmp line
function mart_area:menu_near_show with storage mart:tmp line
