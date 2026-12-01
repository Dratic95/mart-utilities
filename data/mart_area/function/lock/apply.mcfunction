# mart_area:lock/apply
# Takes away block and entity reach while @s stands in an area's
# no-interact strip without access (so nobody can reach in from outside).

attribute @s minecraft:player.block_interaction_range modifier add mart:area_lock -1 add_multiplied_total
attribute @s minecraft:player.entity_interaction_range modifier add mart:area_lock -1 add_multiplied_total
tag @s add mt.locked
title @s actionbar ["",{"text":"You can't interact this close to a private area.","color":"light_purple"}]
