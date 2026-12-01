# mart_tp:rtp/spread
# Lands @s on safe ground within 16 blocks of (x, z). In the Nether it stays
# under the bedrock roof. Sets $ok to 1 when spreadplayers succeeded.
# Macro args: x, z (ints).

$execute if dimension minecraft:the_nether store success score $ok mt.tmp run spreadplayers $(x) $(z) 0 16 under 120 false @s
$execute unless dimension minecraft:the_nether store success score $ok mt.tmp run spreadplayers $(x) $(z) 0 16 false @s
