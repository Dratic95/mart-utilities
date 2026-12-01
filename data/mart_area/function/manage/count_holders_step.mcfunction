execute store result score $u mt.tmp run data get storage mart:tmp hp[0].until
execute if score $u mt.tmp > #now mt.tmp run scoreboard players add $holders mt.tmp 1
data remove storage mart:tmp hp[0]
execute if data storage mart:tmp hp[0] run function mart_area:manage/count_holders_step
