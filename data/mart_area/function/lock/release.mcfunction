# mart_area:lock/release - gives reach back (safe to call when not locked).

attribute @s minecraft:player.block_interaction_range modifier remove mart:area_lock
attribute @s minecraft:player.entity_interaction_range modifier remove mart:area_lock
tag @s remove mt.locked
