execute store result score $u mt.tmp run data get storage mart:tmp pr[0].until
execute if score $u mt.tmp matches 0 run data modify storage mart:tmp tg.deals append from storage mart:tmp pr[0]
execute unless score $u mt.tmp matches 0 if score $u mt.tmp > #now mt.tmp run data modify storage mart:tmp tg.deals append from storage mart:tmp pr[0]
data remove storage mart:tmp pr[0]
execute if data storage mart:tmp pr[0] run function mart_deals:discount/prune_step
