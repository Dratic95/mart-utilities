execute if score $dtype mt.tmp matches 2 run return 0
function mart_deals:discount/best_check
data remove storage mart:tmp dl[0]
execute if data storage mart:tmp dl[0] run function mart_deals:discount/best_step
