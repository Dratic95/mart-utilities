# Something is in hand: no block reach. Says why when the reach is about to
# go, at most every 5 seconds.
scoreboard players set $rb mt.tmp 0
execute if score @s mt.cl_ab matches 0 run return 0
execute if score @s mt.cl_msg > #now mt.tmp run return 0
scoreboard players operation @s mt.cl_msg = #now mt.tmp
scoreboard players add @s mt.cl_msg 100
title @s actionbar {"text":"Empty your hands to use things on this land.","color":"yellow"}
