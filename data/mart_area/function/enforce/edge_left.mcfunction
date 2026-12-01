# Macro args: lx. Eject through the left (west) side of the lock box.
scoreboard players operation $best mt.tmp = $dl mt.tmp
scoreboard players operation $tz mt.tmp = $bz mt.tmp
$scoreboard players set $tx mt.tmp $(lx)
scoreboard players remove $tx mt.tmp 2
