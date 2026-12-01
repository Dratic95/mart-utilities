# mart_claim:team/lead - hands the team to member $arg; @s becomes an officer.
function mart_claim:team/role_check
execute if score $kok mt.tmp matches 0 run return 0
data modify storage mart:tmp tj.r set value 2
function mart_claim:team/set_role with storage mart:tmp tj
function mart_claim:team/set_leader with storage mart:tmp tj
execute store result storage mart:tmp tj.p int 1 run scoreboard players get @s mt.id
data modify storage mart:tmp tj.r set value 1
function mart_claim:team/set_role with storage mart:tmp tj
tellraw @s ["",{"nbt":"prefix.team","storage":"mart:const","interpret":true},{"text":"You handed the team over and are an officer now.","color":"gray"}]
function mart_claim:team/menu
