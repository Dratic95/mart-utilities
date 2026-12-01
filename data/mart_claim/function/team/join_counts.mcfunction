# Macro args: t, p. The team gains $tjc chunks; the player's own list is empty now.
$execute store result score $cn mt.tmp run data get storage mart_claim:data owners."$(t)".n
scoreboard players operation $cn mt.tmp += $tjc mt.tmp
$execute store result storage mart_claim:data owners."$(t)".n int 1 run scoreboard players get $cn mt.tmp
$data modify storage mart_claim:data owners."$(p)".c set value []
$data modify storage mart_claim:data owners."$(p)".n set value 0
