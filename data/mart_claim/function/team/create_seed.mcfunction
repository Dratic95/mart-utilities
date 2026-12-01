# mart_claim:team/create_seed
# Macro args: t (new team), p (its creator). Copies p's land rules (visitor
# rights, explosions, entry) and trust list to the team.
$execute if data storage mart_claim:data owners."$(p)".v run data modify storage mart_claim:data owners."$(t)".v set from storage mart_claim:data owners."$(p)".v
$execute if data storage mart_claim:data owners."$(p)".x run data modify storage mart_claim:data owners."$(t)".x set from storage mart_claim:data owners."$(p)".x
$execute if data storage mart_claim:data owners."$(p)".ne run data modify storage mart_claim:data owners."$(t)".ne set from storage mart_claim:data owners."$(p)".ne
data modify storage mart:tmp ts set value []
$data modify storage mart:tmp ts set from storage mart_claim:data owners."$(p)".t
$data modify storage mart_claim:data owners."$(t)".t set from storage mart:tmp ts
execute if data storage mart:tmp ts[0] run function mart_claim:team/create_seed_step
