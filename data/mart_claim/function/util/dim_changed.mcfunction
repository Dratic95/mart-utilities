# Advancement mart:changed_dimension: @s went through a portal. Check them
# every tick for a moment, like after a teleport (review fix, loop 1).
advancement revoke @s only mart:changed_dimension
# Leaving the End is a respawn without a death: forget the cached limits and
# the area lock so both are applied again (review fix, loop 2).
# Review fix (loop 3): only removing the tag left the modifier in place with
# nothing to ever take it off. Release properly; the area tick locks again
# if the player still stands in a strip.
function mart_area:lock/release
# A portal can drop them inside an area: per-tick area check for 3 s (stress fix).
scoreboard players set @s mt.a_force 60
execute if score #on.claim mt.cfg matches 1 run function mart_claim:enforce/release
execute if score #on.claim mt.cfg matches 1 run function mart_claim:util/moved
