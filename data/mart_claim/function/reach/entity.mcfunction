# mart_claim:reach/entity
# Sets @s's entity reach to $re blocks (3 = untouched, survival reach is 3).

attribute @s minecraft:player.entity_interaction_range modifier remove mart:claim_entity
execute if score $re mt.tmp matches ..0 run attribute @s minecraft:player.entity_interaction_range modifier add mart:claim_entity -1 add_multiplied_total
execute if score $re mt.tmp matches 1 run attribute @s minecraft:player.entity_interaction_range modifier add mart:claim_entity -2 add_value
execute if score $re mt.tmp matches 2 run attribute @s minecraft:player.entity_interaction_range modifier add mart:claim_entity -1 add_value
scoreboard players operation @s mt.cl_ae = $re mt.tmp
function mart_claim:reach/tag
