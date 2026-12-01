# One of @s's own areas (mart:tmp me).
data modify storage mart:tmp line set value {}
data modify storage mart:tmp line.id set from storage mart:tmp me.id
data modify storage mart:tmp line.x1 set from storage mart:tmp me.x1
data modify storage mart:tmp line.z1 set from storage mart:tmp me.z1
data modify storage mart:tmp line.x2 set from storage mart:tmp me.x2
data modify storage mart:tmp line.z2 set from storage mart:tmp me.z2
data modify storage mart:tmp line.dn set from storage mart:tmp me.dn
execute store result score $c mt.tmp run data get storage mart:tmp me.id
execute if data storage mart:tmp me{status:0} run scoreboard players add $c mt.tmp 40200000
execute if data storage mart:tmp me{status:1} run scoreboard players add $c mt.tmp 40300000
execute store result storage mart:tmp line.code int 1 run scoreboard players get $c mt.tmp
execute if data storage mart:tmp me{status:0} run function mart_area:menu_own_pending with storage mart:tmp line
execute if data storage mart:tmp me{status:1} run function mart_area:menu_own_active with storage mart:tmp line
