# One row (z offset $vr) of the 5x5 border scan.
scoreboard players operation $qz mt.tmp = $cz mt.tmp
scoreboard players operation $qz mt.tmp += $vr mt.tmp
scoreboard players set $vc mt.tmp -2
function mart_claim:view/cell
scoreboard players add $vr mt.tmp 1
execute if score $vr mt.tmp matches ..2 run function mart_claim:view/row
