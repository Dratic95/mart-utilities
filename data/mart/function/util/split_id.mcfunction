# mart:util/split_id
# Splits mart:tmp split.id ("namespace:path") into split.ns and split.path,
# used to build translation keys. Ids always contain one ':'.

execute store result score $len mt.tmp run data get storage mart:tmp split.id
data modify storage mart:tmp split.ns set value "minecraft"
data modify storage mart:tmp split.path set from storage mart:tmp split.id
data modify storage mart:tmp split.i set value 0
data modify storage mart:tmp split.j set value 1
scoreboard players set $i mt.tmp 0
function mart:util/split_step with storage mart:tmp split
