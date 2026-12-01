# Macro args: k (region key). Checks every area filed under k, once per pass.
$execute if data storage mart:tmp nv[{k:"$(k)"}] run return 0
$data modify storage mart:tmp nv append value {k:"$(k)"}
$data modify storage mart:tmp nl set from storage mart_area:data ib[{k:"$(k)"}].e
execute if data storage mart:tmp nl[0] run function mart_area:near/step
