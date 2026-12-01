# Macro args: c, x, z. Checks the areas in that region bucket for near/now.
$data modify storage mart:tmp nn set from storage mart_area:data ib[{k:"$(c).$(x).$(z)"}].e
execute if data storage mart:tmp nn[0] run function mart_area:near/now_step
