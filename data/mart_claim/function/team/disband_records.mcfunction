# Macro args: t.
$data remove storage mart_claim:data owners."$(t)"
$data remove storage mart_claim:data teams."$(t)"
$data remove storage mart_claim:data tids[{id:$(t)}]
$data remove storage mart_claim:data over[{t:$(t)}]
