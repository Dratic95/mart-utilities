# mart_claim:ring/edge
# Border particle colour for one side of @s's chunk, right after ring/side
# looked that neighbour up ($o, $perm, $deny). Adds colour * $ew to $eg
# (1 red: limited or kept out, 2 green: may build). Same owner: no edge.

execute if score $o mt.tmp = @s mt.cl_o run return 0
scoreboard players set $ec mt.tmp 1
execute unless score $o mt.tmp matches -1 if score $perm mt.tmp matches 4.. if score $deny mt.tmp matches 0 run scoreboard players set $ec mt.tmp 2
execute if score $o mt.tmp matches -1 if score @s mt.cl_p matches 4.. unless score @s mt.cl_no matches 1 run scoreboard players set $ec mt.tmp 2
scoreboard players operation $ec mt.tmp *= $ew mt.tmp
scoreboard players operation $eg mt.tmp += $ec mt.tmp
