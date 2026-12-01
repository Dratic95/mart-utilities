function mart_claim:team/row with storage mart:tmp tr[0]
data remove storage mart:tmp tr[0]
execute if data storage mart:tmp tr[0] run function mart_claim:team/row_step
