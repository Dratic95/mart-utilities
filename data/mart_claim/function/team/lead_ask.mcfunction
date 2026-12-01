# mart_claim:team/lead_ask - $arg = member who would become leader.
function mart_claim:team/role_check
execute if score $kok mt.tmp matches 0 run return 0
scoreboard players operation $code mt.tmp = $tp mt.tmp
scoreboard players add $code mt.tmp 71200000
data modify storage mart:tmp kk set value {}
execute store result storage mart:tmp kk.code int 1 run scoreboard players get $code mt.tmp
data modify storage mart:tmp kk.p set from storage mart:tmp tj.p
function mart_claim:team/lead_ask_m with storage mart:tmp kk
