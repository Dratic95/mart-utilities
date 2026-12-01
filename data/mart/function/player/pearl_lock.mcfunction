# No reach while a freshly thrown pearl is in flight (mart:player/pearl_guard).
attribute @s minecraft:player.block_interaction_range modifier add mart:pearl_lock -1 add_multiplied_total
attribute @s minecraft:player.entity_interaction_range modifier add mart:pearl_lock -1 add_multiplied_total
# Mining too: the server lets players reach 1 block further than their range,
# so reach 0 alone still allowed breaking a block right beside the landing spot.
attribute @s minecraft:player.block_break_speed modifier add mart:pearl_lock -1 add_multiplied_total
tag @s add mt.pl_lock
