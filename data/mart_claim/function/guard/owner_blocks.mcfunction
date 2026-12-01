# Macro args: o. 0 if owner o allows explosions on their land, else 1.
$execute if data storage mart_claim:data owners."$(o)"{x:1b} run return 0
return 1
