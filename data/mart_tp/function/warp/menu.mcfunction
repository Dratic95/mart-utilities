# mart_tp:warp/menu
# Lists every public warp with a Go button. Context: as the player.

data modify storage mart:tmp wl set from storage mart_tp:data warps
execute unless data storage mart:tmp wl[0] run return run tellraw @s ["",{"nbt":"prefix.tp","storage":"mart:const","interpret":true},{"text":"There are no warps yet.","color":"gray"}]
tellraw @s ["",{"nbt":"prefix.tp","storage":"mart:const","interpret":true},{"text":"Public warps","color":"white"}]
function mart_tp:warp/menu_step
data remove storage mart:tmp wl
