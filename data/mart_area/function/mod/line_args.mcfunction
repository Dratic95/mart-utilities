# Fills mart:tmp line from mart:tmp me (an area record) for moderator rows.
data modify storage mart:tmp line set value {}
data modify storage mart:tmp line.id set from storage mart:tmp me.id
data modify storage mart:tmp line.owner set from storage mart:tmp me.owner
data modify storage mart:tmp line.x1 set from storage mart:tmp me.x1
data modify storage mart:tmp line.z1 set from storage mart:tmp me.z1
data modify storage mart:tmp line.x2 set from storage mart:tmp me.x2
data modify storage mart:tmp line.z2 set from storage mart:tmp me.z2
data modify storage mart:tmp line.dn set from storage mart:tmp me.dn
execute store result score $c mt.tmp run data get storage mart:tmp me.id
scoreboard players add $c mt.tmp 50100000
execute store result storage mart:tmp line.prev int 1 run scoreboard players get $c mt.tmp
scoreboard players add $c mt.tmp 100000
execute store result storage mart:tmp line.ok int 1 run scoreboard players get $c mt.tmp
scoreboard players add $c mt.tmp 100000
execute store result storage mart:tmp line.no int 1 run scoreboard players get $c mt.tmp
scoreboard players add $c mt.tmp 700000
execute store result storage mart:tmp line.rm int 1 run scoreboard players get $c mt.tmp
