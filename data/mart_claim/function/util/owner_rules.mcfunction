# Macro args: o. $v = default visitor rights, $x = 1 if explosions are allowed,
# $nex = 1 if visitors are kept out; mart:tmp dne = that flag as a byte.
scoreboard players set $v mt.tmp 0
scoreboard players set $x mt.tmp 0
scoreboard players set $nex mt.tmp 0
data modify storage mart:tmp dne set value 0b
$execute store result score $v mt.tmp run data get storage mart_claim:data owners."$(o)".v
$execute store result score $x mt.tmp run data get storage mart_claim:data owners."$(o)".x
$execute store result score $nex mt.tmp run data get storage mart_claim:data owners."$(o)".ne
execute if score $nex mt.tmp matches 1 run data modify storage mart:tmp dne set value 1b
