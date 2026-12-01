# Macro args: me. Copies the map of owners who trust player me into mart:tmp tb,
# and their team into $cteam (-2 for none: 0 is the server, so never 0).
data remove storage mart:tmp tb
$data modify storage mart:tmp tb set from storage mart_claim:data tb."$(me)"
scoreboard players set $cteam mt.tmp -2
$execute if data storage mart_claim:data pt."$(me)" store result score $cteam mt.tmp run data get storage mart_claim:data pt."$(me)"
