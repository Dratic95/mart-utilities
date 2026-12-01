# Macro args: o (a team).
$data modify storage mart:tmp on.n set from storage mart_claim:data teams."$(o)".leader
data modify storage mart:tmp on.s set value "'s team"
