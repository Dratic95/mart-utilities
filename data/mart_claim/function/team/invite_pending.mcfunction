# $inv = 1 if @s has an invite that hasn't run out (it is in mart:tmp iv, with
# the inviting team's leader as iv.leader).
scoreboard players set $inv mt.tmp 0
data remove storage mart:tmp iv
data modify storage mart:tmp tq set value {}
execute store result storage mart:tmp tq.p int 1 run scoreboard players get @s mt.id
function mart_claim:team/invite_get with storage mart:tmp tq
execute unless data storage mart:tmp iv.t run return 0
execute store result score $ivu mt.tmp run data get storage mart:tmp iv.until
execute unless score $ivu mt.tmp > #now mt.tmp run return 0
function mart_claim:team/invite_leader with storage mart:tmp iv
execute unless data storage mart:tmp iv.leader run return 0
scoreboard players set $inv mt.tmp 1
