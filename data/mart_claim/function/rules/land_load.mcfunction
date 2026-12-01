# mart_claim:rules/land_load
# The land @s is managing and its rules. Output: $own, $v (default visitor
# rights), $x (1 = explosions allowed), $nex (1 = visitors kept out),
# mart:tmp cw {o}. On team land only officers and the leader may. Returns 1 or 0.

execute unless function mart_claim:util/acting run return 0
execute if score $own mt.tmp matches 1000001.. if score $role mt.tmp matches ..0 run return run function mart_claim:team/need_officer
data modify storage mart:tmp cw set value {}
execute store result storage mart:tmp cw.o int 1 run scoreboard players get $own mt.tmp
function mart_claim:util/owner_rules with storage mart:tmp cw
return 1
