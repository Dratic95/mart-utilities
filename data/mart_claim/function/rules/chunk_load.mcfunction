# mart_claim:rules/chunk_load
# Loads the selected chunk for editing its rules. It must belong to the land
# @s is managing. Output: $own, $v (its visitor rights), mart:tmp cw {d,x,z,o}.
# Returns 1, or 0 after saying why.

execute unless function mart_claim:util/acting run return 0
execute if score $own mt.tmp matches 1000001.. if score $role mt.tmp matches ..0 run return run function mart_claim:team/need_officer
scoreboard players operation $dc mt.tmp = @s mt.cl_sd
scoreboard players operation $cme mt.tmp = @s mt.id
execute unless function mart_claim:lookup/setup run return run function mart_shop:util/stale0
scoreboard players operation $qx mt.tmp = @s mt.cl_sx
scoreboard players operation $qz mt.tmp = @s mt.cl_sz
function mart_claim:lookup/rights
execute if score $o mt.tmp matches -1 run return run function mart_shop:util/stale0
execute unless score $o mt.tmp = $own mt.tmp run return run function mart_shop:util/stale0
execute store result score $v mt.tmp run data get storage mart:tmp ce.v
data modify storage mart:tmp cw set value {}
data modify storage mart:tmp cw.d set from storage mart:tmp rq.d
data modify storage mart:tmp cw.x set from storage mart:tmp rq.x
data modify storage mart:tmp cw.z set from storage mart:tmp rq.z
execute store result storage mart:tmp cw.o int 1 run scoreboard players get $own mt.tmp
return 1
