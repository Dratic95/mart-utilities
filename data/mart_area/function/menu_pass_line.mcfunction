# Shows @s's pass for mart:tmp me, if any is still running.
data modify storage mart:tmp args set value {}
execute store result storage mart:tmp args.p int 1 run scoreboard players get $me mt.tmp
scoreboard players set $u mt.tmp 0
function mart_area:menu_pass_until with storage mart:tmp args
execute unless score $u mt.tmp > #now mt.tmp run return 0
function mart_deals:discount/time_left
data modify storage mart:tmp line set value {}
data modify storage mart:tmp line.id set from storage mart:tmp me.id
data modify storage mart:tmp line.when set from storage mart:tmp dr.when
execute store result score $c mt.tmp run data get storage mart:tmp me.id
scoreboard players add $c mt.tmp 41000000
execute store result storage mart:tmp line.code int 1 run scoreboard players get $c mt.tmp
function mart_area:menu_pass_show with storage mart:tmp line
