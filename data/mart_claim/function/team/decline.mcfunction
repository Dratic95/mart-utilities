# mart_claim:team/decline - throws away the invite waiting for @s.
data modify storage mart:tmp tq set value {}
execute store result storage mart:tmp tq.p int 1 run scoreboard players get @s mt.id
function mart_claim:team/invite_drop with storage mart:tmp tq
tellraw @s ["",{"nbt":"prefix.team","storage":"mart:const","interpret":true},{"text":"Invite declined.","color":"gray"}]
