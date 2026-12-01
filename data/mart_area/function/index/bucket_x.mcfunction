# One region column ($brx) of index/bucket_add.
scoreboard players operation $brz mt.tmp = $bz0 mt.tmp
function mart_area:index/bucket_z
scoreboard players add $brx mt.tmp 1
execute if score $brx mt.tmp <= $bx1 mt.tmp run function mart_area:index/bucket_x
