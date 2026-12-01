# One chunk of the border scan: claimed chunks are added to mart:tmp vl.
scoreboard players operation $qx mt.tmp = $cx mt.tmp
scoreboard players operation $qx mt.tmp += $vc mt.tmp
function mart_claim:lookup/rights
execute unless score $o mt.tmp matches -1 run function mart_claim:view/add
scoreboard players add $vc mt.tmp 1
execute if score $vc mt.tmp matches ..2 run function mart_claim:view/cell
