# Macro args: lx, lw.
scoreboard players operation $best mt.tmp = $dr mt.tmp
scoreboard players operation $tz mt.tmp = $bz mt.tmp
$scoreboard players set $tx mt.tmp $(lx)
$scoreboard players add $tx mt.tmp $(lw)
scoreboard players add $tx mt.tmp 2
