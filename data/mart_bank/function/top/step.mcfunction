# Considers bt.list[0], drops it, and recurses.

data modify storage mart_bank:data topb.cur set value {}
data modify storage mart_bank:data topb.cur.id set from storage mart_bank:data topb.list[0].id
data remove storage mart_bank:data topb.list[0]
function mart_bank:api/get with storage mart_bank:data topb.cur
execute if score $bal mt.tmp matches 1.. run function mart_bank:top/insert
scoreboard players remove $btn mt.tmp 1
execute if score $btn mt.tmp matches 1.. if data storage mart_bank:data topb.list[0] run function mart_bank:top/step
