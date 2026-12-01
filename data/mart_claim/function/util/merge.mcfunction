# mart_claim:util/merge
# $perm = rights $perm and $t together: the higher block level (0 none,
# 2 use, 4 build) plus entities (1) if either has them. Changes $t.

scoreboard players operation $pe mt.tmp = $perm mt.tmp
scoreboard players operation $pe mt.tmp %= #2 mt.const
scoreboard players operation $perm mt.tmp -= $pe mt.tmp
scoreboard players operation $te mt.tmp = $t mt.tmp
scoreboard players operation $te mt.tmp %= #2 mt.const
scoreboard players operation $t mt.tmp -= $te mt.tmp
scoreboard players operation $perm mt.tmp > $t mt.tmp
scoreboard players operation $pe mt.tmp > $te mt.tmp
scoreboard players operation $perm mt.tmp += $pe mt.tmp
