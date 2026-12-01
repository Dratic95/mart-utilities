# Macro args: lz.
scoreboard players operation $best mt.tmp = $dt mt.tmp
scoreboard players operation $tx mt.tmp = $bx mt.tmp
$scoreboard players set $tz mt.tmp $(lz)
scoreboard players remove $tz mt.tmp 2
