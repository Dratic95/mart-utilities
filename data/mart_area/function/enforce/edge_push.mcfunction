# mart_area:enforce/edge_push
# Pushes @s out through the nearest side of the area.
# Macro args: x1, z1, x2, z2 (area), lx, lz, lw, ld (lock box).

scoreboard players operation $bx mt.tmp = $cx mt.tmp
scoreboard players operation $bx mt.tmp /= #100 mt.const
scoreboard players operation $bz mt.tmp = $cz mt.tmp
scoreboard players operation $bz mt.tmp /= #100 mt.const
$scoreboard players set $dl mt.tmp $(x1)
scoreboard players operation $dl mt.tmp *= #-1 mt.const
scoreboard players operation $dl mt.tmp += $bx mt.tmp
$scoreboard players set $dr mt.tmp $(x2)
scoreboard players operation $dr mt.tmp -= $bx mt.tmp
$scoreboard players set $dt mt.tmp $(z1)
scoreboard players operation $dt mt.tmp *= #-1 mt.const
scoreboard players operation $dt mt.tmp += $bz mt.tmp
$scoreboard players set $db mt.tmp $(z2)
scoreboard players operation $db mt.tmp -= $bz mt.tmp

# Default: keep the column, then move one coordinate past the nearest side.
# Nearest side whose landing spot is inside the world border (stress fix: it
# could push players out of the world). If none is, the left side as before.
scoreboard players operation $tx mt.tmp = $bx mt.tmp
scoreboard players operation $tz mt.tmp = $bz mt.tmp
scoreboard players set $best mt.tmp 2147483647
scoreboard players operation $bc mt.tmp = #srv.bcx mt.cfg
$scoreboard players set $bt mt.tmp $(lx)
scoreboard players remove $bt mt.tmp 2
execute store result score $eb mt.tmp run function mart:util/border_ok
$execute if score $eb mt.tmp matches 1 run function mart_area:enforce/edge_left {lx:$(lx)}
$scoreboard players set $bt mt.tmp $(lx)
$scoreboard players add $bt mt.tmp $(lw)
scoreboard players add $bt mt.tmp 2
execute store result score $eb mt.tmp run function mart:util/border_ok
$execute if score $eb mt.tmp matches 1 if score $dr mt.tmp < $best mt.tmp run function mart_area:enforce/edge_right {lx:$(lx),lw:$(lw)}
scoreboard players operation $bc mt.tmp = #srv.bcz mt.cfg
$scoreboard players set $bt mt.tmp $(lz)
scoreboard players remove $bt mt.tmp 2
execute store result score $eb mt.tmp run function mart:util/border_ok
$execute if score $eb mt.tmp matches 1 if score $dt mt.tmp < $best mt.tmp run function mart_area:enforce/edge_top {lz:$(lz)}
$scoreboard players set $bt mt.tmp $(lz)
$scoreboard players add $bt mt.tmp $(ld)
scoreboard players add $bt mt.tmp 2
execute store result score $eb mt.tmp run function mart:util/border_ok
$execute if score $eb mt.tmp matches 1 if score $db mt.tmp < $best mt.tmp run function mart_area:enforce/edge_bottom {lz:$(lz),ld:$(ld)}
$execute if score $best mt.tmp matches 2147483647 run function mart_area:enforce/edge_left {lx:$(lx)}

data modify storage mart:tmp ep set value {}
execute store result storage mart:tmp ep.x int 1 run scoreboard players get $tx mt.tmp
execute store result storage mart:tmp ep.z int 1 run scoreboard players get $tz mt.tmp
scoreboard players set $ok mt.tmp 0
function mart_area:enforce/edge_land with storage mart:tmp ep
