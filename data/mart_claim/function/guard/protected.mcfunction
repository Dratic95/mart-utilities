# mart_claim:guard/protected
# Returns 1 if a blast at the execution position could reach protected land:
# the chunk itself or the neighbours within 8 blocks (a TNT blast breaks
# blocks up to about 7 blocks away).

execute unless function mart_claim:pos/here run return 0
scoreboard players set $cme mt.tmp -1
execute unless function mart_claim:lookup/setup run return 0
# Nothing claimed in the regions around: done (review fix, loop 2).
execute unless function mart_claim:ring/any_near run return 0
scoreboard players operation $qx mt.tmp = $cx mt.tmp
scoreboard players operation $qz mt.tmp = $cz mt.tmp
execute if function mart_claim:guard/check run return 1
# 8 blocks always reach exactly one neighbour on each axis.
scoreboard players operation $gx mt.tmp = $cx mt.tmp
execute if score $lx mt.tmp matches ..7 run scoreboard players remove $gx mt.tmp 1
execute if score $lx mt.tmp matches 8.. run scoreboard players add $gx mt.tmp 1
scoreboard players operation $gz mt.tmp = $cz mt.tmp
execute if score $lz mt.tmp matches ..7 run scoreboard players remove $gz mt.tmp 1
execute if score $lz mt.tmp matches 8.. run scoreboard players add $gz mt.tmp 1
scoreboard players operation $qx mt.tmp = $gx mt.tmp
execute if function mart_claim:guard/check run return 1
scoreboard players operation $qx mt.tmp = $cx mt.tmp
scoreboard players operation $qz mt.tmp = $gz mt.tmp
execute if function mart_claim:guard/check run return 1
scoreboard players operation $qx mt.tmp = $gx mt.tmp
execute if function mart_claim:guard/check run return 1
return 0
