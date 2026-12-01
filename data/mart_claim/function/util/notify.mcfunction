# mart_claim:util/notify
# Tells owner $own about notice $k (details $na, $nb) when someone else (staff)
# changed their land: now if they are online, otherwise on their next join.
# Team land: the team's leader is told. Nothing for your own or server land.

scoreboard players operation $nown mt.tmp = $own mt.tmp
data modify storage mart:tmp nt set value {}
execute store result storage mart:tmp nt.o int 1 run scoreboard players get $own mt.tmp
execute if score $nown mt.tmp matches 1000001.. run function mart_claim:util/notify_team with storage mart:tmp nt
execute if score $nown mt.tmp = @s mt.id run return 0
# A member acting on their own team's land is not staff (review fix, teams
# loop 1: the leader was told "a moderator" did it).
execute if score $own mt.tmp matches 1000001.. if score @s mt.team = $own mt.tmp run return 0
execute if score $nown mt.tmp matches ..0 run return 0
execute store result storage mart:tmp nt.p int 1 run scoreboard players get $nown mt.tmp
execute store result storage mart:tmp nt.k int 1 run scoreboard players get $k mt.tmp
execute store result storage mart:tmp nt.a int 1 run scoreboard players get $na mt.tmp
execute store result storage mart:tmp nt.b int 1 run scoreboard players get $nb mt.tmp
scoreboard players set $online mt.tmp 0
execute as @a if score @s mt.id = $nown mt.tmp run scoreboard players set $online mt.tmp 1
execute as @a if score @s mt.id = $nown mt.tmp run function mart_claim:notice/show with storage mart:tmp nt
execute if score $online mt.tmp matches 0 run function mart:player/queue_notice with storage mart:tmp nt
