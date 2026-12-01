# Macro args: o, p. $v = rights owner o gave player p. Returns 1 if trusted.
$execute unless data storage mart_claim:data owners."$(o)".t[{p:$(p)}] run return 0
$execute store result score $v mt.tmp run data get storage mart_claim:data owners."$(o)".t[{p:$(p)}].b
return 1
