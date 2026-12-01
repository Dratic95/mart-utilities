# Adds chunk $qx $qz to the outline list with its colour.
function mart_claim:util/category
data modify storage mart:tmp ve set value {col:"[1.0,0.25,0.25]"}
execute if score $cat mt.tmp matches 1 run data modify storage mart:tmp ve.col set value "[0.3,1.0,0.3]"
execute if score $cat mt.tmp matches 2 run data modify storage mart:tmp ve.col set value "[1.0,0.75,0.1]"
execute if score $cat mt.tmp matches 3 run data modify storage mart:tmp ve.col set value "[0.3,0.9,1.0]"
execute store result storage mart:tmp ve.x int 16 run scoreboard players get $qx mt.tmp
execute store result storage mart:tmp ve.z int 16 run scoreboard players get $qz mt.tmp
data modify storage mart:tmp vl append from storage mart:tmp ve
