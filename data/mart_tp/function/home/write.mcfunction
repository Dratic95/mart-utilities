# mart_tp:home/write
# Macro args: p, n. Stores mart:tmp h as slot n for player p (replacing it).

$execute unless data storage mart_tp:data homes[{p:$(p)}] run data modify storage mart_tp:data homes append value {p:$(p),slots:[]}
$data remove storage mart_tp:data homes[{p:$(p)}].slots[{n:$(n)}]
$data modify storage mart_tp:data homes[{p:$(p)}].slots append from storage mart:tmp h
