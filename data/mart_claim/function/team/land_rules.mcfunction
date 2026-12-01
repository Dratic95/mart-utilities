# [Land rules] in the team menu: edit the team's land (officers and the leader).
function mart_claim:team/my
execute unless score $tmy mt.tmp matches 1000001.. run return run function mart_claim:team/not_in
execute unless score $trole mt.tmp matches 1.. run return run function mart_claim:team/need_officer
scoreboard players operation @s mt.cl_as = $tmy mt.tmp
function mart_claim:rules/land_view
