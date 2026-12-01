# Macro args: o, t.
$execute if data storage mart_claim:data teams."$(t)".m[{p:$(o),r:1}] run scoreboard players set @s mt.cl_po $(t)
$execute if data storage mart_claim:data teams."$(t)".m[{p:$(o),r:2}] run scoreboard players set @s mt.cl_po $(t)
