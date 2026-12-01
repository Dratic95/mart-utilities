# @s is next to land that keeps visitors out but outside it: remember this
# block as the place to send them back to. Input: $bx $by $bz (fresh).
scoreboard players operation @s mt.cl_ox = $bx mt.tmp
scoreboard players operation @s mt.cl_oy = $by mt.tmp
scoreboard players operation @s mt.cl_oz = $bz mt.tmp
scoreboard players operation @s mt.cl_od = @s mt.cl_dim
scoreboard players operation @s mt.cl_ot = #now mt.tmp
