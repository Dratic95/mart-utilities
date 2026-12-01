# mart:tmp tj = {t: @s's team, p: $tp} and $tpr = $tp's role in it (-1 if not a member).
data modify storage mart:tmp tj set value {}
execute store result storage mart:tmp tj.t int 1 run scoreboard players get $tmy mt.tmp
execute store result storage mart:tmp tj.o int 1 run scoreboard players get $tmy mt.tmp
execute store result storage mart:tmp tj.p int 1 run scoreboard players get $tp mt.tmp
scoreboard players set $tpr mt.tmp -1
function mart_claim:team/tpr_m with storage mart:tmp tj
