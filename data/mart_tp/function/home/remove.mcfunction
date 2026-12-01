# mart_tp:home/remove
# Macro args: p, n. Returns 1 if a home was removed.

$execute unless data storage mart_tp:data homes[{p:$(p)}].slots[{n:$(n)}] run return 0
$data remove storage mart_tp:data homes[{p:$(p)}].slots[{n:$(n)}]
return 1
