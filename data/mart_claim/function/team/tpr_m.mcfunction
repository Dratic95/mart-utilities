# Macro args: t, p.
$execute if data storage mart_claim:data teams."$(t)".m[{p:$(p)}] store result score $tpr mt.tmp run data get storage mart_claim:data teams."$(t)".m[{p:$(p)}].r
