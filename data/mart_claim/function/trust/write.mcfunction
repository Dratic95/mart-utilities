# mart_claim:trust/write
# Macro args: o, p, b. Stores the trust entry in the owner's list and in the
# reverse index tb that rights lookups use.
$data remove storage mart_claim:data owners."$(o)".t[{p:$(p)}]
$data modify storage mart_claim:data owners."$(o)".t append value {p:$(p),b:$(b)}
$data modify storage mart_claim:data tb."$(p)"."$(o)" set value $(b)
