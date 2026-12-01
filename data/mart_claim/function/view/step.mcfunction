function mart_claim:view/outline with storage mart:tmp vl[0]
data remove storage mart:tmp vl[0]
execute if data storage mart:tmp vl[0] run function mart_claim:view/step
