scoreboard players operation $qx mt.tmp = $kx1 mt.tmp
function mart_claim:api/conflict_cell
execute if score $khit mt.tmp matches 1 run return 0
scoreboard players add $qz mt.tmp 1
execute if score $qz mt.tmp <= $kz2 mt.tmp run function mart_claim:api/conflict_row
