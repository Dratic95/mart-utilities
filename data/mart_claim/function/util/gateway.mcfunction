# Advancement mart:entered_gateway: an End gateway teleports within the same
# dimension, so check @s every tick for a moment (review fix, loop 5).
advancement revoke @s only mart:entered_gateway
# End gateways move players far: per-tick area check for 3 s (stress fix).
scoreboard players set @s mt.a_force 60
execute if score #on.claim mt.cfg matches 1 run function mart_claim:util/moved
