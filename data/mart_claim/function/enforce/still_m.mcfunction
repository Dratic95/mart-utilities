# Macro args: x, z (block column). 1 if @s is within 0.49 of its centre at
# their own height. A volume selector would be at least a block wide and let
# a player 0.6 into the next block pass; this can only miss near the corners,
# which just means a normal position read.
# Review fix (claims loop 3): "positioned" moves a whole-number x/z to the
# block centre (12 -> 12.5), so the macro ints get ".0" to mean the corner.
$execute positioned $(x).0 ~ $(z).0 positioned ~0.5 ~ ~0.5 if entity @s[distance=..0.49] run return 1
return 0
