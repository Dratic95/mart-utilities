# Macro args: dim, x, z. Lands on solid ground at the centre.
scoreboard players set $ok mt.tmp 0
$execute in $(dim) if dimension minecraft:the_nether store success score $ok mt.tmp run spreadplayers $(x) $(z) 0 1 under 120 false @s
$execute in $(dim) unless dimension minecraft:the_nether store success score $ok mt.tmp run spreadplayers $(x) $(z) 0 1 false @s
$execute if score $ok mt.tmp matches 0 in $(dim) run tp @s $(x) 120 $(z)
execute if score $ok mt.tmp matches 0 run effect give @s minecraft:slow_falling 15 0 true
function mart_claim:api/refresh
