# $holders = passes on mart:tmp ar that haven't run out.
scoreboard players set $holders mt.tmp 0
data modify storage mart:tmp hp set from storage mart:tmp ar.passes
execute if data storage mart:tmp hp[0] run function mart_area:manage/count_holders_step
data remove storage mart:tmp hp
