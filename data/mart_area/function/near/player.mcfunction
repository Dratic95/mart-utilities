# mart_area:near/player
# Checks the areas filed under the 512-block region @s stands in (only the
# first player in each region does the work). Context: as/at the player.

execute if dimension minecraft:overworld run data modify storage mart:tmp nb set value {c:"o"}
execute if dimension minecraft:the_nether run data modify storage mart:tmp nb set value {c:"n"}
execute if dimension minecraft:the_end run data modify storage mart:tmp nb set value {c:"e"}
execute unless dimension minecraft:overworld unless dimension minecraft:the_nether unless dimension minecraft:the_end run return run function mart_area:near/bucket {k:"*.."}
# A marker's Pos is cheap to read (a player's whole NBT is not).
execute summon minecraft:marker run function mart_area:near/where
function mart_area:near/bucket_key with storage mart:tmp nb
