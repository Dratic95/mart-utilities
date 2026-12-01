# Macro args: id. Puts that owner's chunk list up next (left empty if none).
data modify storage mart_claim:data rebuild.rl set value []
$data modify storage mart_claim:data rebuild.rl set from storage mart_claim:data owners."$(id)".c
# Whose list this is, so a chunk named in two lists is counted once (stress fix, scale N3).
$data modify storage mart_claim:data rebuild.ro set value $(id)
