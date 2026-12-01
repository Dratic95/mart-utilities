# mart_claim:team/create
# Starts a team with @s as its leader; their land becomes the team's land.

function mart_claim:team/my
execute if score $tmy mt.tmp matches 1000001.. run return run tellraw @s ["",{"nbt":"prefix.team","storage":"mart:const","interpret":true},{"text":"You're already in a team.","color":"red"}]
execute store result score $tnew mt.tmp run data get storage mart_claim:data tnext
execute unless score $tnew mt.tmp matches 1000001.. run scoreboard players set $tnew mt.tmp 1000001
scoreboard players operation $tnx mt.tmp = $tnew mt.tmp
scoreboard players add $tnx mt.tmp 1
execute store result storage mart_claim:data tnext int 1 run scoreboard players get $tnx mt.tmp
data modify storage mart:tmp tj set value {r:2}
execute store result storage mart:tmp tj.t int 1 run scoreboard players get $tnew mt.tmp
execute store result storage mart:tmp tj.o int 1 run scoreboard players get $tnew mt.tmp
execute store result storage mart:tmp tj.p int 1 run scoreboard players get @s mt.id
function mart_claim:team/create_m with storage mart:tmp tj
function mart_claim:util/owner_init with storage mart:tmp tj
# The team starts with the creator's land rules and trust list, so private land
# stays private and trusted friends keep access (review fix, teams loop 1).
function mart_claim:team/create_seed with storage mart:tmp tj
function mart_claim:team/join_apply
tellraw @s ["",{"nbt":"prefix.team","storage":"mart:const","interpret":true},{"text":"You started a team. Your land is now team land. ","color":"green"},{"text":"[Invite someone]","color":"green","clickEvent":{"action":"run_command","value":"/trigger mt.click set 70200000"}}]
function mart_claim:team/menu
