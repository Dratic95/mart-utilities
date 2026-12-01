# mart_claim:ring/build
# -----------------------------------------------------------------------------
# Works out @s's rights in the chunk they stand in and how the 8 chunks around
# it compare, and caches all of it on @s (architecture.md, section 12).
# Runs when @s changes chunk or dimension and after any rule change (#rev).
# Input: $cx $cz $dc (mart_claim:pos/here). Context: as/at the player.
# -----------------------------------------------------------------------------

scoreboard players operation @s mt.cl_cx = $cx mt.tmp
scoreboard players operation @s mt.cl_cz = $cz mt.tmp
scoreboard players operation @s mt.cl_dim = $dc mt.tmp
scoreboard players operation @s mt.cl_rev = #rev mt.cl_rev
scoreboard players reset @s mt.cl_bx

# Previous owner, for the "Entering ..." note (not shown on the very first pass).
scoreboard players set $known mt.tmp 0
execute if score @s mt.cl_o = @s mt.cl_o run scoreboard players set $known mt.tmp 1
scoreboard players operation $old mt.tmp = @s mt.cl_o

scoreboard players operation $cme mt.tmp = @s mt.id
execute unless function mart_claim:lookup/setup run return run function mart_claim:ring/wild
# Nothing claimed in the regions around: all wilderness, no chunk lookups.
execute unless function mart_claim:ring/any_near run return run function mart_claim:ring/wild

#> The chunk @s stands in
scoreboard players operation $qx mt.tmp = $cx mt.tmp
scoreboard players operation $qz mt.tmp = $cz mt.tmp
function mart_claim:lookup/rights
scoreboard players operation @s mt.cl_p = $perm mt.tmp
scoreboard players operation @s mt.cl_o = $o mt.tmp
scoreboard players operation @s mt.cl_no = $deny mt.tmp
scoreboard players operation $he mt.tmp = $perm mt.tmp
scoreboard players operation $he mt.tmp %= #2 mt.const
scoreboard players operation $hb mt.tmp = $perm mt.tmp
scoreboard players operation $hb mt.tmp -= $he mt.tmp

#> The 8 around it, clockwise from the west (north is -z)
tag @s remove mt.cl_fence
tag @s remove mt.cl_mixed
tag @s remove mt.cl_nearno
tag @s remove mt.cl_edge
# Closed sides for keepout ($ndb: 1 west, 2 east, 4 north, 8 south) and border
# colours ($eg, ring/edge after each of the four sides).
scoreboard players set $ndb mt.tmp 0
scoreboard players set $eg mt.tmp 0
scoreboard players remove $qx mt.tmp 1
function mart_claim:ring/side
scoreboard players operation @s mt.cl_w = $f mt.tmp
execute if score $deny mt.tmp matches 1 run scoreboard players add $ndb mt.tmp 1
scoreboard players set $ew mt.tmp 1
function mart_claim:ring/edge
scoreboard players remove $qz mt.tmp 1
function mart_claim:ring/side
scoreboard players operation @s mt.cl_nw = $f mt.tmp
scoreboard players add $qx mt.tmp 1
function mart_claim:ring/side
scoreboard players operation @s mt.cl_n = $f mt.tmp
execute if score $deny mt.tmp matches 1 run scoreboard players add $ndb mt.tmp 4
scoreboard players set $ew mt.tmp 16
function mart_claim:ring/edge
scoreboard players add $qx mt.tmp 1
function mart_claim:ring/side
scoreboard players operation @s mt.cl_ne = $f mt.tmp
scoreboard players add $qz mt.tmp 1
function mart_claim:ring/side
scoreboard players operation @s mt.cl_e = $f mt.tmp
execute if score $deny mt.tmp matches 1 run scoreboard players add $ndb mt.tmp 2
scoreboard players set $ew mt.tmp 4
function mart_claim:ring/edge
scoreboard players add $qz mt.tmp 1
function mart_claim:ring/side
scoreboard players operation @s mt.cl_se = $f mt.tmp
scoreboard players remove $qx mt.tmp 1
function mart_claim:ring/side
scoreboard players operation @s mt.cl_s = $f mt.tmp
execute if score $deny mt.tmp matches 1 run scoreboard players add $ndb mt.tmp 8
scoreboard players set $ew mt.tmp 64
function mart_claim:ring/edge
scoreboard players remove $qx mt.tmp 1
function mart_claim:ring/side
scoreboard players operation @s mt.cl_sw = $f mt.tmp

scoreboard players operation @s mt.cl_nd = $ndb mt.tmp
scoreboard players operation @s mt.cl_eg = $eg mt.tmp
execute if score $eg mt.tmp matches 1.. run tag @s add mt.cl_edge
function mart_claim:util/hot_state
execute if score $known mt.tmp matches 1 unless score $old mt.tmp = @s mt.cl_o run function mart_claim:ring/announce
