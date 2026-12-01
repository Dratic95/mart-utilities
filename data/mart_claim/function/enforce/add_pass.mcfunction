# Inside an area of this land's owner with a valid pass: add the pass rights.
# When they add anything, reach is later capped at the distance to the area
# edge ($passlb blocks / $passle entities, mt.cl_pd from mart_area:enforce/pass_rights).
scoreboard players operation $pbase mt.tmp = $perm mt.tmp
scoreboard players operation $t mt.tmp = @s mt.cl_pp
function mart_claim:util/merge
# Cap only what the pass raised (review fix, loop 2): a trusted builder in
# the area must keep full block reach at its edge.
scoreboard players operation $be0 mt.tmp = $pbase mt.tmp
scoreboard players operation $be0 mt.tmp %= #2 mt.const
scoreboard players operation $bb0 mt.tmp = $pbase mt.tmp
scoreboard players operation $bb0 mt.tmp -= $be0 mt.tmp
scoreboard players operation $be1 mt.tmp = $perm mt.tmp
scoreboard players operation $be1 mt.tmp %= #2 mt.const
scoreboard players operation $bb1 mt.tmp = $perm mt.tmp
scoreboard players operation $bb1 mt.tmp -= $be1 mt.tmp
# Use -> Build within reach of the area edge: keep only the visitor's own Use
# (mining can't be limited by distance, and capping reach would also cut the
# Use they already had; review fix, loop 3).
execute if score $bb1 mt.tmp > $bb0 mt.tmp if score $bb0 mt.tmp matches 2.. if score @s mt.cl_pd matches ..4 run function mart_claim:enforce/pass_keep_use
execute if score $bb1 mt.tmp > $bb0 mt.tmp run scoreboard players set $passlb mt.tmp 1
execute if score $be1 mt.tmp > $be0 mt.tmp run scoreboard players set $passle mt.tmp 1
