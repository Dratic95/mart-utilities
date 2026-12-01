# mart_bank:api/transfer
# -----------------------------------------------------------------------------
# Moves $amt from $from to $to, all or nothing. Both sides are checked before
# anything changes. Returns 1 on success; on failure returns 0 and sets
# $why: 1 = payer can't afford it, 2 = recipient would pass the balance cap.
# Input: $from, $to, $amt (>= 0).
# -----------------------------------------------------------------------------

scoreboard players set $why mt.tmp 0
data modify storage mart:tmp tf set value {}
execute store result storage mart:tmp tf.from int 1 run scoreboard players get $from mt.tmp
execute store result storage mart:tmp tf.to int 1 run scoreboard players get $to mt.tmp

# Payer side
function mart_bank:api/transfer_get_from with storage mart:tmp tf
scoreboard players operation $fb mt.tmp = $bal mt.tmp
execute if score $fb mt.tmp < $amt mt.tmp run scoreboard players set $why mt.tmp 1
execute if score $why mt.tmp matches 1 run return 0

# Recipient side
function mart_bank:api/transfer_get_to with storage mart:tmp tf
scoreboard players operation $room mt.tmp = #bank.max mt.cfg
scoreboard players operation $room mt.tmp -= $bal mt.tmp
execute if score $amt mt.tmp > $room mt.tmp run scoreboard players set $why mt.tmp 2
execute if score $why mt.tmp matches 2 run return 0

# Both checks passed: apply.
function mart_bank:api/transfer_apply with storage mart:tmp tf
return 1
