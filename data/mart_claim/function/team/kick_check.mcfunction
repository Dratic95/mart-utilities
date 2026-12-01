# mart_claim:team/kick_check
# May @s kick player $arg? Officers may kick members, the leader anyone else.
# Output: $kok (1 yes), $tp, mart:tmp tj {t, p}. Says why when not.

scoreboard players set $kok mt.tmp 0
scoreboard players operation $tp mt.tmp = $arg mt.tmp
function mart_claim:team/my
execute unless score $tmy mt.tmp matches 1000001.. run return run function mart_claim:team/not_in
execute unless score $trole mt.tmp matches 1.. run return run function mart_claim:team/need_officer
execute if score $tp mt.tmp = @s mt.id run return run function mart:util/stale
function mart_claim:team/tj_arg
execute if score $tpr mt.tmp matches -1 run return run function mart:util/stale
execute if score $tpr mt.tmp >= $trole mt.tmp run return run function mart_claim:team/need_leader
scoreboard players set $kok mt.tmp 1
