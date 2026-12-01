# mart_claim:api/home_blocked
# /sethome: 1 (and says why) if @s may not use blocks where they stand.
# Context: as/at the player.

execute if entity @s[tag=mt.bypass] run return 0
execute unless function mart_claim:pos/here run return 0
scoreboard players operation $cme mt.tmp = @s mt.id
execute unless function mart_claim:lookup/setup run return 0
scoreboard players operation $qx mt.tmp = $cx mt.tmp
scoreboard players operation $qz mt.tmp = $cz mt.tmp
function mart_claim:lookup/rights
execute if score $perm mt.tmp matches 2.. run return 0
tellraw @s ["",{"nbt":"prefix.tp","storage":"mart:const","interpret":true},{"text":"You can't set a home on someone else's land unless they let you use things there.","color":"red"}]
return 1
