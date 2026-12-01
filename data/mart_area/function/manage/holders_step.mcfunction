execute store result score $u mt.tmp run data get storage mart:tmp hp[0].until
execute if score $u mt.tmp > #now mt.tmp run function mart_area:manage/holders_line
data remove storage mart:tmp hp[0]
execute if data storage mart:tmp hp[0] run function mart_area:manage/holders_step
