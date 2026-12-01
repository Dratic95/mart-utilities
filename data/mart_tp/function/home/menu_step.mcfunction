# mart_tp:home/menu_step
# Draws slot $n, then recurses until every slot is shown.

execute store result storage mart:tmp hm.n int 1 run scoreboard players get $n mt.tmp
scoreboard players operation $c mt.tmp = $n mt.tmp
scoreboard players add $c mt.tmp 600000
execute store result storage mart:tmp hm.go int 1 run scoreboard players get $c mt.tmp
scoreboard players add $c mt.tmp 100000
execute store result storage mart:tmp hm.set int 1 run scoreboard players get $c mt.tmp
scoreboard players add $c mt.tmp 100000
execute store result storage mart:tmp hm.del int 1 run scoreboard players get $c mt.tmp
function mart_tp:home/menu_line with storage mart:tmp hm

scoreboard players add $n mt.tmp 1
execute if score $n mt.tmp <= #tp.homes mt.cfg run function mart_tp:home/menu_step
