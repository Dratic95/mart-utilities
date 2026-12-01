function mart_area:near/check with storage mart:tmp nl[0]
data remove storage mart:tmp nl[0]
execute if data storage mart:tmp nl[0] run function mart_area:near/step
