# mart_claim:admin/unclaim
# -----------------------------------------------------------------------------
# OP: /function mart_claim:admin/unclaim
# Removes the claim on the chunk you stand in, whoever owns it. The owner is
# told now or on their next join.
# -----------------------------------------------------------------------------

execute unless entity @s[type=player] run return fail
function mart_claim:util/select_here
scoreboard players operation $cme mt.tmp = @s mt.id
execute unless function mart_claim:lookup/setup run return fail
scoreboard players operation $qx mt.tmp = $cx mt.tmp
scoreboard players operation $qz mt.tmp = $cz mt.tmp
function mart_claim:lookup/rights
execute if score $o mt.tmp matches -1 run return run tellraw @s ["",{"nbt":"prefix.land","storage":"mart:const","interpret":true},{"text":"This chunk isn't claimed.","color":"gray"}]
data modify storage mart:tmp cw set value {}
data modify storage mart:tmp cw.d set from storage mart:tmp rq.d
data modify storage mart:tmp cw.x set from storage mart:tmp rq.x
data modify storage mart:tmp cw.z set from storage mart:tmp rq.z
execute store result storage mart:tmp cw.o int 1 run scoreboard players get $o mt.tmp
function mart_claim:unclaim/write with storage mart:tmp cw
function mart_claim:util/bump
scoreboard players operation $own mt.tmp = $o mt.tmp
scoreboard players set $k mt.tmp 104
scoreboard players operation $na mt.tmp = $cx mt.tmp
scoreboard players operation $nb mt.tmp = $cz mt.tmp
function mart_claim:util/notify
tellraw @s ["",{"nbt":"prefix.land","storage":"mart:const","interpret":true},{"text":"Chunk unclaimed.","color":"green"}]
