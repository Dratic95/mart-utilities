# mart_claim:team/my
# @s's team and role: $tmy (team id, -2 for none), $trole (0 member,
# 1 officer, 2 leader, -1 none). Read from storage, so always current.

scoreboard players set $tmy mt.tmp -2
scoreboard players set $trole mt.tmp -1
data modify storage mart:tmp tq set value {}
execute store result storage mart:tmp tq.p int 1 run scoreboard players get @s mt.id
function mart_claim:team/my_m with storage mart:tmp tq
