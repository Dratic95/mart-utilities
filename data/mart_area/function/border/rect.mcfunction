# mart_area:border/rect
# Macro args: x1, z1, x2, z2 (outer edges), c (red or green). Draws the four
# edges, one particle every 2 blocks; $bw / $bdd are the side lengths.
# (".0": positioned would otherwise move whole numbers to the block centre.)
# Performance (teams review loop 4): the loops are plain functions, one per
# colour, so no macro line is parsed again for every particle.
scoreboard players set $bi mt.tmp 0
$execute if data storage mart:tmp bd{c:"red"} positioned $(x1).0 ~0.3 $(z1).0 run function mart_area:border/run_x_red
$execute if data storage mart:tmp bd{c:"green"} positioned $(x1).0 ~0.3 $(z1).0 run function mart_area:border/run_x_green
scoreboard players set $bi mt.tmp 0
$execute if data storage mart:tmp bd{c:"red"} positioned $(x1).0 ~0.3 $(z2).0 run function mart_area:border/run_x_red
$execute if data storage mart:tmp bd{c:"green"} positioned $(x1).0 ~0.3 $(z2).0 run function mart_area:border/run_x_green
scoreboard players set $bi mt.tmp 0
$execute if data storage mart:tmp bd{c:"red"} positioned $(x1).0 ~0.3 $(z1).0 run function mart_area:border/run_z_red
$execute if data storage mart:tmp bd{c:"green"} positioned $(x1).0 ~0.3 $(z1).0 run function mart_area:border/run_z_green
scoreboard players set $bi mt.tmp 0
$execute if data storage mart:tmp bd{c:"red"} positioned $(x2).0 ~0.3 $(z1).0 run function mart_area:border/run_z_red
$execute if data storage mart:tmp bd{c:"green"} positioned $(x2).0 ~0.3 $(z1).0 run function mart_area:border/run_z_green
