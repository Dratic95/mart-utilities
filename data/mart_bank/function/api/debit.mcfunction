# mart_bank:api/debit
# Takes $amt (>= 0) from player $pid. Returns 0 (nothing changes) if they
# can't afford it, 1 on success. Input: $pid, $amt.

data modify storage mart:tmp bk set value {}
execute store result storage mart:tmp bk.id int 1 run scoreboard players get $pid mt.tmp
function mart_bank:api/get with storage mart:tmp bk
execute if score $bal mt.tmp < $amt mt.tmp run return 0
scoreboard players operation $bal mt.tmp -= $amt mt.tmp
function mart_bank:api/put with storage mart:tmp bk
return 1
