# mart_claim:team/leave_ask - says what leaving costs and asks to confirm.

function mart_claim:team/my
execute unless score $tmy mt.tmp matches 1000001.. run return run function mart_claim:team/not_in
data modify storage mart:tmp tm set value {}
execute store result storage mart:tmp tm.t int 1 run scoreboard players get $tmy mt.tmp
function mart_claim:team/load with storage mart:tmp tm
execute store result score $tn mt.tmp run data get storage mart:tmp team.m
execute if score $trole mt.tmp matches 2 if score $tn mt.tmp matches 2.. run return run tellraw @s ["",{"nbt":"prefix.team","storage":"mart:const","interpret":true},{"text":"You lead this team. Hand it to someone else first ([Make leader] next to their name), or disband it.","color":"red"}]
execute if score $trole mt.tmp matches 2 run return run function mart_claim:team/disband_ask
function mart_claim:team/tj_self
function mart_claim:team/count_by
tellraw @s ["",{"nbt":"prefix.team","storage":"mart:const","interpret":true},{"text":"The ","color":"yellow"},{"score":{"name":"$tjc","objective":"mt.tmp"},"color":"white"},{"text":" chunk(s) you claimed for the team become your own land again, as far as your own allowance goes. Any beyond it are unclaimed. ","color":"yellow"},{"text":"[Leave team]","color":"red","clickEvent":{"action":"run_command","value":"/trigger mt.click set 70600000"}},{"text":" "},{"text":"[Cancel]","color":"gray","clickEvent":{"action":"run_command","value":"/trigger mt.click set 70000000"}}]
