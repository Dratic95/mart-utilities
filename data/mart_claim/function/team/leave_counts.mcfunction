# Macro args: t, p.
$data remove storage mart_claim:data owners."$(t)".c[{by:$(p)}]
$execute store result score $cn mt.tmp run data get storage mart_claim:data owners."$(t)".n
# Every list entry is dropped above, stale ones too, so n goes down by the list
# size $tjl, keeping n equal to the list length (review fix, teams loop 3).
scoreboard players operation $cn mt.tmp -= $tjl mt.tmp
execute if score $cn mt.tmp matches ..-1 run scoreboard players set $cn mt.tmp 0
$execute store result storage mart_claim:data owners."$(t)".n int 1 run scoreboard players get $cn mt.tmp
