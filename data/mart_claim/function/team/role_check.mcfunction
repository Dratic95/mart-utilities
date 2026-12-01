# mart_claim:team/role_check
# For leader-only changes to member $arg. Output: $kok, $tp, $tpr, tj.
scoreboard players set $kok mt.tmp 0
scoreboard players operation $tp mt.tmp = $arg mt.tmp
function mart_claim:team/my
execute unless score $tmy mt.tmp matches 1000001.. run return run function mart_claim:team/not_in
execute unless score $trole mt.tmp matches 2 run return run function mart_claim:team/need_leader
execute if score $tp mt.tmp = @s mt.id run return run function mart:util/stale
function mart_claim:team/tj_arg
execute if score $tpr mt.tmp matches -1 run return run function mart:util/stale
scoreboard players set $kok mt.tmp 1
