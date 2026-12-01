# 1 if chunk $qx $qz is claimed and its owner hasn't allowed explosions.
execute store result storage mart:tmp rq.x int 1 run scoreboard players get $qx mt.tmp
execute store result storage mart:tmp rq.z int 1 run scoreboard players get $qz mt.tmp
function mart_claim:lookup/chunk with storage mart:tmp rq
execute unless data storage mart:tmp ce run return 0
return run function mart_claim:guard/owner_blocks with storage mart:tmp ce
