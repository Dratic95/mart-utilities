# Macro args: o. Stores $b as the number of chunks owner o has bought.
$execute store result storage mart_claim:data owners."$(o)".b int 1 run scoreboard players get $b mt.tmp
