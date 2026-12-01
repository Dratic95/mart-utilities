# mart_claim:team/leave - @s leaves; the chunks they claimed are unclaimed.

function mart_claim:team/my
execute unless score $tmy mt.tmp matches 1000001.. run return run function mart_claim:team/not_in
execute if score $trole mt.tmp matches 2 run return run function mart:util/stale
function mart_claim:team/tj_self
function mart_claim:team/tell_team {k:2}
function mart_claim:team/leave_apply
scoreboard players operation @s mt.cl_as = @s mt.id
tellraw @s ["",{"nbt":"prefix.team","storage":"mart:const","interpret":true},{"text":"You left the team. You kept ","color":"gray"},{"score":{"name":"$tjk","objective":"mt.tmp"},"color":"white"},{"text":" chunk(s) as your own land","color":"gray"}]
execute if score $tjc mt.tmp matches 1.. run tellraw @s ["",{"text":"  ","color":"gray"},{"score":{"name":"$tjc","objective":"mt.tmp"},"color":"white"},{"text":" more were over your own allowance and were unclaimed.","color":"gray"}]
