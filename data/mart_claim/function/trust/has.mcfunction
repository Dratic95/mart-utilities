# Macro args: o, p. 1 if owner o trusts player p.
$execute if data storage mart_claim:data owners."$(o)".t[{p:$(p)}] run return 1
return 0
