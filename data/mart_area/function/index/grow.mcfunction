# Grows the core box by $m on every side -> $gx $gz $gw $gd.
scoreboard players operation $gx mt.tmp = $x1 mt.tmp
scoreboard players operation $gx mt.tmp -= $m mt.tmp
scoreboard players operation $gz mt.tmp = $z1 mt.tmp
scoreboard players operation $gz mt.tmp -= $m mt.tmp
scoreboard players operation $gw mt.tmp = $w mt.tmp
scoreboard players operation $gw mt.tmp += $m mt.tmp
scoreboard players operation $gw mt.tmp += $m mt.tmp
scoreboard players operation $gd mt.tmp = $d mt.tmp
scoreboard players operation $gd mt.tmp += $m mt.tmp
scoreboard players operation $gd mt.tmp += $m mt.tmp
