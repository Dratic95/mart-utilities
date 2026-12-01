# mart_claim:api/rights_dest
# Rights of @s on the column mart:tmp dest.{dim,bx,bz}. Returns 0-5 and
# leaves the owner in $o (-1 wilderness).

scoreboard players set $o mt.tmp -1
# Unclaimable dimensions return early: don't leave an old $deny behind (review fix, teams loop 2).
scoreboard players set $deny mt.tmp 0
scoreboard players set $dc mt.tmp 0
execute if data storage mart:tmp dest{dim:"minecraft:overworld"} run scoreboard players set $dc mt.tmp 1
execute if data storage mart:tmp dest{dim:"minecraft:the_nether"} run scoreboard players set $dc mt.tmp 2
execute if data storage mart:tmp dest{dim:"minecraft:the_end"} run scoreboard players set $dc mt.tmp 3
scoreboard players operation $cme mt.tmp = @s mt.id
execute unless function mart_claim:lookup/setup run return 5
execute store result score $qx mt.tmp run data get storage mart:tmp dest.bx
execute store result score $qz mt.tmp run data get storage mart:tmp dest.bz
scoreboard players operation $qx mt.tmp /= #16 mt.const
scoreboard players operation $qz mt.tmp /= #16 mt.const
function mart_claim:lookup/rights
return run scoreboard players get $perm mt.tmp
