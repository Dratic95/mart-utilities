# Macro args: lz, ld.
scoreboard players operation $best mt.tmp = $db mt.tmp
scoreboard players operation $tx mt.tmp = $bx mt.tmp
$scoreboard players set $tz mt.tmp $(lz)
$scoreboard players add $tz mt.tmp $(ld)
scoreboard players add $tz mt.tmp 2
