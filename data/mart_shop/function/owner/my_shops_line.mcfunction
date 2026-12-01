# Builds the row for ms[0].

data modify storage mart:tmp line set value {tag:""}
data modify storage mart:tmp line.id set from storage mart:tmp ms[0].id
data modify storage mart:tmp line.x set from storage mart:tmp ms[0].x
data modify storage mart:tmp line.y set from storage mart:tmp ms[0].y
data modify storage mart:tmp line.z set from storage mart:tmp ms[0].z
data modify storage mart:tmp line.dn set from storage mart:tmp ms[0].dn
execute if data storage mart:tmp se{admin:1b} run data modify storage mart:tmp line.tag set value " [admin]"
execute store result storage mart:tmp line.n int 1 run data get storage mart:tmp ms[0].listings
execute store result score $c mt.tmp run data get storage mart:tmp ms[0].id
scoreboard players add $c mt.tmp 20200000
execute store result storage mart:tmp line.code int 1 run scoreboard players get $c mt.tmp
function mart_shop:owner/my_shops_show with storage mart:tmp line
