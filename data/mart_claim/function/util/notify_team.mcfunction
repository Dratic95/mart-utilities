# Macro args: o (a team). $nown = its leader, who gets the team's notices.
$execute store result score $nown mt.tmp run data get storage mart_claim:data teams."$(o)".leader
