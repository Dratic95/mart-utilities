# Next chunk of the disband list (team/disband_chunk).
data remove storage mart:tmp dl[0]
execute if data storage mart:tmp dl[0] run function mart_claim:team/disband_chunk
