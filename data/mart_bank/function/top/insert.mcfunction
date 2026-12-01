# Inserts bt.cur (balance $bal) into the sorted bt.top list, keeping 10.

execute store result storage mart_bank:data topb.cur.b int 1 run scoreboard players get $bal mt.tmp
execute store result score $size mt.tmp run data get storage mart_bank:data topb.top
execute if score $size mt.tmp matches 10.. store result score $last mt.tmp run data get storage mart_bank:data topb.top[9].b
execute if score $size mt.tmp matches 10.. if score $bal mt.tmp <= $last mt.tmp run return 0

data modify storage mart_bank:data topb.walk set from storage mart_bank:data topb.top
scoreboard players set $i mt.tmp 0
function mart_bank:top/find
execute store result storage mart_bank:data topb.cur.i int 1 run scoreboard players get $i mt.tmp
function mart_bank:top/insert_at with storage mart_bank:data topb.cur
data remove storage mart_bank:data topb.top[10]
