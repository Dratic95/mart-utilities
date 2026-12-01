# mart_claim:team/accept - joins the team whose invite is waiting for @s.

function mart_claim:team/my
execute if score $tmy mt.tmp matches 1000001.. run return run tellraw @s ["",{"nbt":"prefix.team","storage":"mart:const","interpret":true},{"text":"You're already in a team.","color":"red"}]
function mart_claim:team/invite_pending
execute if score $inv mt.tmp matches 0 run return run tellraw @s ["",{"nbt":"prefix.team","storage":"mart:const","interpret":true},{"text":"That invite has run out. Ask for a new one.","color":"red"}]
data modify storage mart:tmp tm set value {}
data modify storage mart:tmp tm.t set from storage mart:tmp iv.t
function mart_claim:team/load with storage mart:tmp tm
execute store result score $tn mt.tmp run data get storage mart:tmp team.m
execute if score $tn mt.tmp >= #cl.tsize mt.cfg run return run tellraw @s ["",{"nbt":"prefix.team","storage":"mart:const","interpret":true},{"text":"That team is full now.","color":"red"}]
data modify storage mart:tmp tj set value {r:0}
data modify storage mart:tmp tj.t set from storage mart:tmp iv.t
data modify storage mart:tmp tj.o set from storage mart:tmp iv.t
execute store result storage mart:tmp tj.p int 1 run scoreboard players get @s mt.id
function mart_claim:team/join_apply
function mart_claim:team/tell_team {k:1}
function mart_claim:team/menu
