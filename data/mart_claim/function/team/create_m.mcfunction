# Macro args: t, p.
$data modify storage mart_claim:data teams."$(t)" set value {id:$(t),leader:$(p),m:[]}
$data modify storage mart_claim:data tids append value {id:$(t)}
