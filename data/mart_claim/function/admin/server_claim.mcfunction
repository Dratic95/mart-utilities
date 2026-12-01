# mart_claim:admin/server_claim
# -----------------------------------------------------------------------------
# OP: /function mart_claim:admin/server_claim
# Claims the chunk you stand in as server land (spawn, towns). No allowance,
# no neighbour check. Set what visitors may do there with the mt.mod tag:
# /trigger claims, click the chunk, [Moderate this land], [Land rules].
# -----------------------------------------------------------------------------

execute unless entity @s[type=player] run return fail
function mart_claim:util/select_here
scoreboard players operation $cme mt.tmp = @s mt.id
execute unless function mart_claim:lookup/setup run return run tellraw @s ["",{"nbt":"prefix.land","storage":"mart:const","interpret":true},{"text":"Nothing can be claimed in this dimension.","color":"red"}]
scoreboard players operation $qx mt.tmp = $cx mt.tmp
scoreboard players operation $qz mt.tmp = $cz mt.tmp
function mart_claim:lookup/rights
execute unless score $o mt.tmp matches -1 run return run tellraw @s ["",{"nbt":"prefix.land","storage":"mart:const","interpret":true},{"text":"This chunk is already claimed (see admin/info).","color":"red"}]
data modify storage mart:tmp cw set value {o:0,by:0}
data modify storage mart:tmp cw.d set from storage mart:tmp rq.d
data modify storage mart:tmp cw.x set from storage mart:tmp rq.x
data modify storage mart:tmp cw.z set from storage mart:tmp rq.z
function mart_claim:util/owner_init with storage mart:tmp cw
function mart_claim:claim/write with storage mart:tmp cw
function mart_claim:util/bump
tellraw @s ["",{"nbt":"prefix.land","storage":"mart:const","interpret":true},{"text":"Chunk claimed as server land.","color":"green"}]
