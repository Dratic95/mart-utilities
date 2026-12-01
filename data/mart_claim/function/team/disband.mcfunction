# mart_claim:team/disband - leader only.
function mart_claim:team/my
execute unless score $tmy mt.tmp matches 1000001.. run return run function mart_claim:team/not_in
execute unless score $trole mt.tmp matches 2 run return run function mart_claim:team/need_leader
scoreboard players operation $dteam mt.tmp = $tmy mt.tmp
function mart_claim:team/disband_apply
scoreboard players operation @s mt.cl_as = @s mt.id
tellraw @s ["",{"nbt":"prefix.team","storage":"mart:const","interpret":true},{"text":"The team was disbanded.","color":"gray"}]
