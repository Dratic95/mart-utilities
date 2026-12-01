# mart_claim:ring/side
# One neighbour: $f = 1 if @s has lower block rights in chunk $qx $qz than
# where they stand ($hb), + 2 if lower entity rights ($he). Land that keeps
# @s out counts as lower for both (and tags mt.cl_nearno).

function mart_claim:lookup/rights
scoreboard players operation $ne mt.tmp = $perm mt.tmp
scoreboard players operation $ne mt.tmp %= #2 mt.const
scoreboard players operation $nb mt.tmp = $perm mt.tmp
scoreboard players operation $nb mt.tmp -= $ne mt.tmp
scoreboard players set $f mt.tmp 0
execute if score $nb mt.tmp < $hb mt.tmp run scoreboard players add $f mt.tmp 1
execute if score $ne mt.tmp < $he mt.tmp run scoreboard players add $f mt.tmp 2
execute if score $deny mt.tmp matches 1 run scoreboard players set $f mt.tmp 3
execute if score $deny mt.tmp matches 1 run tag @s add mt.cl_nearno
execute if score $f mt.tmp matches 1.. run tag @s add mt.cl_fence
execute if score $ne mt.tmp matches 0 unless score $o mt.tmp matches -1 unless score $o mt.tmp = @s mt.cl_o run tag @s add mt.cl_mixed
