# mart_bank:api/credit
# -----------------------------------------------------------------------------
# Adds $amt (>= 0) to player $pid. Refuses (returns 0, nothing changes) if
# that would pass the balance cap; returns 1 on success. Works offline.
# Input: $pid, $amt.
# -----------------------------------------------------------------------------

data modify storage mart:tmp bk set value {}
execute store result storage mart:tmp bk.id int 1 run scoreboard players get $pid mt.tmp
function mart_bank:api/get with storage mart:tmp bk
scoreboard players operation $room mt.tmp = #bank.max mt.cfg
scoreboard players operation $room mt.tmp -= $bal mt.tmp
execute if score $amt mt.tmp > $room mt.tmp run return 0
scoreboard players operation $bal mt.tmp += $amt mt.tmp
function mart_bank:api/put with storage mart:tmp bk
return 1
