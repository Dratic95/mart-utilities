# Removes expired entries from mart:tmp tg.deals.

data modify storage mart:tmp pr set from storage mart:tmp tg.deals
data modify storage mart:tmp tg.deals set value []
execute if data storage mart:tmp pr[0] run function mart_deals:discount/prune_step
data remove storage mart:tmp pr
