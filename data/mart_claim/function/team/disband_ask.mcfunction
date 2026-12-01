# mart_claim:team/disband_ask - leader only.
function mart_claim:team/my
execute unless score $tmy mt.tmp matches 1000001.. run return run function mart_claim:team/not_in
execute unless score $trole mt.tmp matches 2 run return run function mart_claim:team/need_leader
tellraw @s ["",{"nbt":"prefix.team","storage":"mart:const","interpret":true},{"text":"Disband the team? Everyone gets back the chunks they claimed, as far as their own allowance goes; the rest is unclaimed. ","color":"yellow"},{"text":"[Disband]","color":"dark_red","clickEvent":{"action":"run_command","value":"/trigger mt.click set 71400000"}},{"text":" "},{"text":"[Cancel]","color":"gray","clickEvent":{"action":"run_command","value":"/trigger mt.click set 70000000"}}]
