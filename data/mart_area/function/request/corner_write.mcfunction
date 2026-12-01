# Macro args: p, n (numbers). Stores mart:tmp cr as corner c1 / c2.
$execute unless data storage mart_area:data drafts[{p:$(p)}] run data modify storage mart_area:data drafts append value {p:$(p)}
$data modify storage mart_area:data drafts[{p:$(p)}].c$(n) set from storage mart:tmp cr
