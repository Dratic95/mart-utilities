# Macro args: t. The leader of the inviting team (missing if it was disbanded).
$data modify storage mart:tmp iv.leader set from storage mart_claim:data teams."$(t)".leader
