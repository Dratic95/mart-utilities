# Macro args: d, x, z (region). Returns its count of claimed chunks (0 if none).
$return run data get storage mart_claim:data regions."$(d).$(x).$(z)"
