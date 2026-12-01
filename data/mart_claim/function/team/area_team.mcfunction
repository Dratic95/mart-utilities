# Macro args: p. Returns p's team id, or -9 if they have none.
$execute if data storage mart_claim:data pt."$(p)" run return run data get storage mart_claim:data pt."$(p)"
return -9
