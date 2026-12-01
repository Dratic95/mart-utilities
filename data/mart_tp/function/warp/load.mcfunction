# mart_tp:warp/load
# Macro args: id. Copies the warp into mart:tmp dest.

$data modify storage mart:tmp dest set from storage mart_tp:data warps[{id:$(id)}]
