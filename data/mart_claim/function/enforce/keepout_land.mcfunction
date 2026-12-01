# mart_claim:enforce/keepout_land
# Macro args: x, z. Lands @s on safe ground there (under the roof in the
# Nether) and sets $kdone 1. If there is none (ocean, lava, End void) nothing
# happens and keepout falls back to spawn. Review fix (teams loop 1): this used
# to teleport to the same height instead, which could be inside stone or over
# the void.
scoreboard players set $ok mt.tmp 0
$execute if dimension minecraft:the_nether store success score $ok mt.tmp run spreadplayers $(x) $(z) 0 1 under 120 false @s
$execute unless dimension minecraft:the_nether store success score $ok mt.tmp run spreadplayers $(x) $(z) 0 1 false @s
execute if score $ok mt.tmp matches 1.. run scoreboard players set $kdone mt.tmp 1
