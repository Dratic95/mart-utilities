execute store result storage mart:tmp rq.x int 1 run scoreboard players get $qx mt.tmp
execute store result storage mart:tmp rq.z int 1 run scoreboard players get $qz mt.tmp
function mart_claim:lookup/chunk with storage mart:tmp rq
execute if data storage mart:tmp ce store result score $b mt.tmp run data get storage mart:tmp ce.o
execute if data storage mart:tmp ce unless score $b mt.tmp = $aown mt.tmp unless score $b mt.tmp = $aownt mt.tmp run return run scoreboard players set $khit mt.tmp 1
scoreboard players add $qx mt.tmp 1
execute if score $qx mt.tmp <= $kx2 mt.tmp run function mart_claim:api/conflict_cell
