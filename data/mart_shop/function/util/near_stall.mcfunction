# mart_shop:util/near_stall
# Returns 1 if the stall of shop $sid is within use_range of the executor.
# Macro args: use_range (from mart:config settings.shop, clamped).

$execute as @e[type=interaction,tag=mt.shop,distance=..$(use_range)] if score @s mt.sid = $sid mt.tmp run return 1
return 0
