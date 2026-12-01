function mart_area:enforce/area with storage mart:tmp hl[0]
data remove storage mart:tmp hl[0]
execute if data storage mart:tmp hl[0] run function mart_area:enforce/step
