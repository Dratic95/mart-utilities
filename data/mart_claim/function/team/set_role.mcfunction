# Macro args: t, p, r.
$data modify storage mart_claim:data teams."$(t)".m[{p:$(p)}].r set value $(r)
