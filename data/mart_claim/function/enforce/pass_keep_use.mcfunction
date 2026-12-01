# The pass would raise blocks from Use to Build near the area edge: undo
# that part of the merge ($perm, $bb1 back to the base block level).
scoreboard players operation $perm mt.tmp -= $bb1 mt.tmp
scoreboard players operation $perm mt.tmp += $bb0 mt.tmp
scoreboard players operation $bb1 mt.tmp = $bb0 mt.tmp
