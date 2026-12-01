# Macro args: o (the team).
$execute store result score $n mt.tmp run data get storage mart_claim:data owners."$(o)".n
data modify storage mart:tmp tpm set value []
$data modify storage mart:tmp tpm set from storage mart_claim:data teams."$(o)".m
