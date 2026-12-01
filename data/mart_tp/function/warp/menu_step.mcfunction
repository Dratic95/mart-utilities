# mart_tp:warp/menu_step
# Draws mart:tmp wl[0], drops it, and recurses.

data modify storage mart:tmp line set value {}
data modify storage mart:tmp line.id set from storage mart:tmp wl[0].id
execute store result score $c mt.tmp run data get storage mart:tmp wl[0].id
scoreboard players add $c mt.tmp 1000000
execute store result storage mart:tmp line.code int 1 run scoreboard players get $c mt.tmp
function mart_tp:warp/menu_line with storage mart:tmp line

data remove storage mart:tmp wl[0]
execute if data storage mart:tmp wl[0] run function mart_tp:warp/menu_step
