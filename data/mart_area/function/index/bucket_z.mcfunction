# One region ($brx, $brz) of index/bucket_add.
execute store result storage mart:tmp bk.x int 1 run scoreboard players get $brx mt.tmp
execute store result storage mart:tmp bk.z int 1 run scoreboard players get $brz mt.tmp
function mart_area:index/bucket_put with storage mart:tmp bk
scoreboard players add $brz mt.tmp 1
execute if score $brz mt.tmp <= $bz1 mt.tmp run function mart_area:index/bucket_z
