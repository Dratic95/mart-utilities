# One trust entry of the creator: the reverse index gets it for the team too.
data modify storage mart:tmp ts[0].o set from storage mart:tmp tj.t
function mart_claim:team/create_seed_tb with storage mart:tmp ts[0]
data remove storage mart:tmp ts[0]
execute if data storage mart:tmp ts[0] run function mart_claim:team/create_seed_step
