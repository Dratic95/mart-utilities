# mart_area:near/now
# One player's proximity check against the areas filed under their 512-block
# region (index/bucket_add), with the same boxes as near/check. Marks them
# mt.near and puts the areas they are near on the hot list for this tick's
# enforcement. Context: as/at the player.
# Stress fix (scale N4): it used to walk the whole index every tick.

tag @s add mt.a_now
execute if dimension minecraft:overworld run data modify storage mart:tmp nb set value {c:"o"}
execute if dimension minecraft:the_nether run data modify storage mart:tmp nb set value {c:"n"}
execute if dimension minecraft:the_end run data modify storage mart:tmp nb set value {c:"e"}
execute unless dimension minecraft:overworld unless dimension minecraft:the_nether unless dimension minecraft:the_end run data modify storage mart:tmp nb set value {c:"*",x:"",z:""}
execute if dimension minecraft:overworld run execute summon minecraft:marker run function mart_area:near/where
execute if dimension minecraft:the_nether run execute summon minecraft:marker run function mart_area:near/where
execute if dimension minecraft:the_end run execute summon minecraft:marker run function mart_area:near/where
function mart_area:near/now_bucket with storage mart:tmp nb
data remove storage mart:tmp nn
tag @s remove mt.a_now
execute store result score #hot mt.tmp run data get storage mart_area:data hot
