function mart_claim:trust/row with storage mart:tmp tl[0]
data remove storage mart:tmp tl[0]
execute if data storage mart:tmp tl[0] run function mart_claim:trust/row_step
