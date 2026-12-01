# Counts entries (from the front) that are >= $bal into $i.

execute unless data storage mart_bank:data topb.walk[0] run return 0
execute store result score $wb mt.tmp run data get storage mart_bank:data topb.walk[0].b
execute if score $wb mt.tmp < $bal mt.tmp run return 0
scoreboard players add $i mt.tmp 1
data remove storage mart_bank:data topb.walk[0]
function mart_bank:top/find
