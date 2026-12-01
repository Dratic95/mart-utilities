data modify storage mart:tmp me set from storage mart:tmp ml[0]
execute if data storage mart:tmp me{status:0} run function mart_area:mod/queue_line
data remove storage mart:tmp ml[0]
execute if data storage mart:tmp ml[0] run function mart_area:mod/queue_step
