# mart_claim:reach/block
# Sets @s's block reach to $rb blocks (5 = untouched). Survival reach is 4.5,
# so 1-4 are an add_value of $rb - 4.5; 0 multiplies it away completely.

attribute @s minecraft:player.block_interaction_range modifier remove mart:claim_block
execute if score $rb mt.tmp matches ..0 run attribute @s minecraft:player.block_interaction_range modifier add mart:claim_block -1 add_multiplied_total
execute if score $rb mt.tmp matches 1 run attribute @s minecraft:player.block_interaction_range modifier add mart:claim_block -3.5 add_value
execute if score $rb mt.tmp matches 2 run attribute @s minecraft:player.block_interaction_range modifier add mart:claim_block -2.5 add_value
execute if score $rb mt.tmp matches 3 run attribute @s minecraft:player.block_interaction_range modifier add mart:claim_block -1.5 add_value
execute if score $rb mt.tmp matches 4 run attribute @s minecraft:player.block_interaction_range modifier add mart:claim_block -0.5 add_value
scoreboard players operation @s mt.cl_ab = $rb mt.tmp
function mart_claim:reach/tag
