data modify storage mart:tmp row set value {}
data modify storage mart:tmp row.iid set from storage mart:tmp pg[0].iid
data modify storage mart:tmp row.ns set from storage mart:tmp pg[0].ns
data modify storage mart:tmp row.path set from storage mart:tmp pg[0].path
data modify storage mart:tmp row.slot set from storage mart:tmp pg[0].slot
execute store result score $c mt.tmp run data get storage mart:tmp pg[0].slot
scoreboard players add $c mt.tmp 31200000
execute store result storage mart:tmp row.code int 1 run scoreboard players get $c mt.tmp
function mart_deals:discount/scope_line with storage mart:tmp row
data remove storage mart:tmp pg[0]
execute if data storage mart:tmp pg[0] run function mart_deals:discount/scope_step
