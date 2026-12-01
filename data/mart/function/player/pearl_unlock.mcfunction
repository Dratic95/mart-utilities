# The pearl landed (or broke): normal reach; the area and land checks this tick
# apply their own limits if the new spot needs them.
attribute @s minecraft:player.block_interaction_range modifier remove mart:pearl_lock
attribute @s minecraft:player.entity_interaction_range modifier remove mart:pearl_lock
attribute @s minecraft:player.block_break_speed modifier remove mart:pearl_lock
tag @s remove mt.pl_lock
