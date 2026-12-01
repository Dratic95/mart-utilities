# Macro args: t. Copies team t into mart:tmp team.
data remove storage mart:tmp team
$data modify storage mart:tmp team set from storage mart_claim:data teams."$(t)"
