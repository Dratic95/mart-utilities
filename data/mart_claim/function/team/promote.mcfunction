# mart_claim:team/promote - member $arg becomes an officer (leader only).
function mart_claim:team/role_check
execute if score $kok mt.tmp matches 0 run return 0
execute unless score $tpr mt.tmp matches 0 run return run function mart:util/stale
data modify storage mart:tmp tj.r set value 1
function mart_claim:team/set_role with storage mart:tmp tj
function mart_claim:team/menu
