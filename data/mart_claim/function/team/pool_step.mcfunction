function mart_claim:team/pool_one with storage mart:tmp tpm[0]
data remove storage mart:tmp tpm[0]
execute if data storage mart:tmp tpm[0] run function mart_claim:team/pool_step
