# Macro args: f, t. The old owner keeps nothing; the new one gains $count.
$data modify storage mart_claim:data owners."$(f)".c set value []
$data modify storage mart_claim:data owners."$(f)".n set value 0
$execute store result score $cn mt.tmp run data get storage mart_claim:data owners."$(t)".n
scoreboard players operation $cn mt.tmp += $count mt.tmp
$execute store result storage mart_claim:data owners."$(t)".n int 1 run scoreboard players get $cn mt.tmp
