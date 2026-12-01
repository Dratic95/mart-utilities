# mart_area:enforce/pass_team
# Macro args: o (area owner, in a team). Sets @s mt.cl_po to the team when o
# is one of its officers or its leader.
data modify storage mart:tmp ptm set value {}
$data modify storage mart:tmp ptm.o set value $(o)
$execute store result storage mart:tmp ptm.t int 1 run data get storage mart_claim:data pt."$(o)"
function mart_area:enforce/pass_team_m with storage mart:tmp ptm
