# Macro args: x1, z1, x2, z2 (outer edges), mx, mz (middles). Columns of
# particles at the 4 corners and 4 side middles, visible to @s only.
# Edges get ".0" (particle positions centre whole numbers); the middles stay
# centred on their block (review fix, claims loop 4).
$particle minecraft:end_rod $(x1).0 ~1 $(z1).0 0 5 0 0 40 force @s
$particle minecraft:end_rod $(x2).0 ~1 $(z1).0 0 5 0 0 40 force @s
$particle minecraft:end_rod $(x1).0 ~1 $(z2).0 0 5 0 0 40 force @s
$particle minecraft:end_rod $(x2).0 ~1 $(z2).0 0 5 0 0 40 force @s
$particle minecraft:happy_villager $(mx) ~1 $(z1).0 0 5 0 0 20 force @s
$particle minecraft:happy_villager $(mx) ~1 $(z2).0 0 5 0 0 20 force @s
$particle minecraft:happy_villager $(x1).0 ~1 $(mz) 0 5 0 0 20 force @s
$particle minecraft:happy_villager $(x2).0 ~1 $(mz) 0 5 0 0 20 force @s
