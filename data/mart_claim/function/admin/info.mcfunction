# mart_claim:admin/info
# -----------------------------------------------------------------------------
# OP: /function mart_claim:admin/info
# Who owns the chunk you stand in, and its rules.
# -----------------------------------------------------------------------------

execute unless entity @s[type=player] run return fail
function mart_claim:util/select_here
scoreboard players operation $cme mt.tmp = @s mt.id
execute unless function mart_claim:lookup/setup run return run tellraw @s ["",{"nbt":"prefix.land","storage":"mart:const","interpret":true},{"text":"Nothing can be claimed in this dimension.","color":"gray"}]
scoreboard players operation $qx mt.tmp = $cx mt.tmp
scoreboard players operation $qz mt.tmp = $cz mt.tmp
function mart_claim:lookup/rights
execute if score $o mt.tmp matches -1 run return run tellraw @s ["",{"nbt":"prefix.land","storage":"mart:const","interpret":true},{"text":"Chunk ","color":"gray"},{"score":{"name":"$cx","objective":"mt.tmp"},"color":"white"},{"text":", ","color":"gray"},{"score":{"name":"$cz","objective":"mt.tmp"},"color":"white"},{"text":" is wilderness.","color":"gray"}]
execute store result score $rp mt.tmp run data get storage mart:tmp ce.v
function mart_claim:util/rights_text
function mart_claim:util/oname
execute store result storage mart:tmp on.x int 1 run scoreboard players get $cx mt.tmp
execute store result storage mart:tmp on.z int 1 run scoreboard players get $cz mt.tmp
function mart_claim:admin/info_show with storage mart:tmp on
