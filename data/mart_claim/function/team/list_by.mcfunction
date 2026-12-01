# Macro args: t, p. mart:tmp dl = the team's chunks claimed by p.
$data modify storage mart:tmp dl append from storage mart_claim:data owners."$(t)".c[{by:$(p)}]
