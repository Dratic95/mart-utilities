# mart_claim:claim/write
# Macro args: d, x, z (the chunk), o (its new owner; the owner record must
# exist), by (who claimed it). New chunks follow the owner's land rules.

$data modify storage mart_claim:data chunks."$(d).$(x).$(z)" set value {o:$(o),v:0,c:0b,by:$(by)}
$data modify storage mart_claim:data chunks."$(d).$(x).$(z)".v set from storage mart_claim:data owners."$(o)".v
$data modify storage mart_claim:data chunks."$(d).$(x).$(z)".ne set from storage mart_claim:data owners."$(o)".ne
$data modify storage mart_claim:data owners."$(o)".c append value {k:"$(d).$(x).$(z)",d:"$(d)",x:$(x),z:$(z),by:$(by)}
$execute store result score $cn mt.tmp run data get storage mart_claim:data owners."$(o)".n
scoreboard players add $cn mt.tmp 1
$execute store result storage mart_claim:data owners."$(o)".n int 1 run scoreboard players get $cn mt.tmp
# Region index (see util/region_change)
$data modify storage mart:tmp rg set value {d:"$(d)"}
$scoreboard players set $rgx mt.tmp $(x)
$scoreboard players set $rgz mt.tmp $(z)
scoreboard players set $rgd mt.tmp 1
function mart_claim:util/region_change
# During a rebuild the new chunk could be counted twice (now, and again when
# the rebuild reaches this owner): start the rebuild over, as unclaims do (stress fix).
execute if data storage mart_claim:data rebuild run function mart_claim:util/regions_rebuild
