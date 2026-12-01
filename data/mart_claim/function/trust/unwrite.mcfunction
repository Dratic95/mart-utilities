# Macro args: o, p.
$data remove storage mart_claim:data owners."$(o)".t[{p:$(p)}]
$data remove storage mart_claim:data tb."$(p)"."$(o)"
