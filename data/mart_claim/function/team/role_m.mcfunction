# Macro args: t, p. $trole = p's role in team t (0 if the field is missing).
scoreboard players set $trole mt.tmp 0
$execute store result score $trole mt.tmp run data get storage mart_claim:data teams."$(t)".m[{p:$(p)}].r
