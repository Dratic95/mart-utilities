# mart:tmp tj = {t: @s's team ($tmy), p: @s}.
data modify storage mart:tmp tj set value {}
execute store result storage mart:tmp tj.t int 1 run scoreboard players get $tmy mt.tmp
execute store result storage mart:tmp tj.o int 1 run scoreboard players get $tmy mt.tmp
execute store result storage mart:tmp tj.p int 1 run scoreboard players get @s mt.id
