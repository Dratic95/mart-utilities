# Macro args: t.
data modify storage mart:tmp tdm set value []
$data modify storage mart:tmp tdm set from storage mart_claim:data teams."$(t)".m
