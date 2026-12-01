# Macro args: x, z. Lands on safe ground there (under the roof in the
# Nether); if no safe ground exists, keeps the current height.
$execute if dimension minecraft:the_nether store success score $ok mt.tmp run spreadplayers $(x) $(z) 0 1 under 120 false @s
$execute unless dimension minecraft:the_nether store success score $ok mt.tmp run spreadplayers $(x) $(z) 0 1 false @s
# Review fix (claims loop 4): "$(x).5" is the centre of the wrong block for
# negative x (-7.5 lies in block -8); tp centres whole numbers by itself.
$execute if score $ok mt.tmp matches 0 run tp @s $(x) ~ $(z)
