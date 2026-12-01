# mart_tp:home/load
# Macro args: p (player id), n (slot). Copies the home into mart:tmp dest.

$data modify storage mart:tmp dest set from storage mart_tp:data homes[{p:$(p)}].slots[{n:$(n)}]
