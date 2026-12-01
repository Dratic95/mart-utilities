# Macro args: t, p, r.
$data remove storage mart_claim:data teams."$(t)".m[{p:$(p)}]
$data modify storage mart_claim:data teams."$(t)".m append value {p:$(p),r:$(r)}
$data modify storage mart_claim:data pt."$(p)" set value $(t)
$data remove storage mart_claim:data invites."$(p)"
