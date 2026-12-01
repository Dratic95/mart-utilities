function mart_claim:rules/default_one with storage mart:tmp dl[0]
data remove storage mart:tmp dl[0]
execute if data storage mart:tmp dl[0] run function mart_claim:rules/default_step
