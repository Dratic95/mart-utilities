data modify storage mart:tmp ar set from storage mart:tmp rb[0]
execute if data storage mart:tmp ar{status:1} run function mart_area:index/add
data remove storage mart:tmp rb[0]
execute if data storage mart:tmp rb[0] run function mart_area:index/rebuild_step
