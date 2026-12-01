# Macro args: dir, d (score holder of that direction's distance). Remembers
# the nearest open direction so far.
$scoreboard players operation $kbest mt.tmp = $$(d) mt.tmp
$scoreboard players set $kdir mt.tmp $(dir)
