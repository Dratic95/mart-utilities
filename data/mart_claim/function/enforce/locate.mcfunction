# mart_claim:enforce/locate
# Reads where @s stands and rebuilds their cached rights after a change of
# chunk or dimension, or of any rule (#rev). Leaves $bx $bz $lx $lz for the
# fence. Returns 0 if the position could not be read.

execute unless function mart_claim:pos/here run return 0
scoreboard players set $chg mt.tmp 0
execute unless score @s mt.cl_cx = $cx mt.tmp run scoreboard players set $chg mt.tmp 1
execute unless score @s mt.cl_cz = $cz mt.tmp run scoreboard players set $chg mt.tmp 1
execute unless score @s mt.cl_dim = $dc mt.tmp run scoreboard players set $chg mt.tmp 1
execute unless score @s mt.cl_rev = #rev mt.cl_rev run scoreboard players set $chg mt.tmp 1
execute if score $chg mt.tmp matches 1 run function mart_claim:ring/build
return 1
