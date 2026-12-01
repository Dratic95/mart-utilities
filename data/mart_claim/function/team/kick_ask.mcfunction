# mart_claim:team/kick_ask - $arg = player id.
function mart_claim:team/kick_check
execute if score $kok mt.tmp matches 0 run return 0
function mart_claim:team/count_by
scoreboard players operation $code mt.tmp = $tp mt.tmp
scoreboard players add $code mt.tmp 70800000
data modify storage mart:tmp kk set value {}
execute store result storage mart:tmp kk.code int 1 run scoreboard players get $code mt.tmp
data modify storage mart:tmp kk.p set from storage mart:tmp tj.p
function mart_claim:team/kick_ask_m with storage mart:tmp kk
