# mart_bank:admin/take
# OP: /function mart_bank:admin/take {player:"Steve",amount:100}
# Takes up to the amount (never below 0) and reports what was taken.

$data modify storage mart:tmp adm set value {player:"$(player)"}
$scoreboard players set $amt mt.tmp $(amount)
function mart_bank:admin/lookup with storage mart:tmp adm
execute unless score $pid mt.tmp matches 1.. run return run function mart_bank:admin/unknown
execute unless score $amt mt.tmp matches 1.. run return run function mart_bank:admin/bad_amount

data modify storage mart:tmp bk set value {}
execute store result storage mart:tmp bk.id int 1 run scoreboard players get $pid mt.tmp
function mart_bank:api/get with storage mart:tmp bk
execute if score $amt mt.tmp > $bal mt.tmp run scoreboard players operation $amt mt.tmp = $bal mt.tmp
function mart_bank:api/debit
scoreboard players set $kind mt.tmp 10
scoreboard players set $other mt.tmp 0
execute if score $amt mt.tmp matches 1.. run function mart_bank:api/log
function mart_bank:admin/report
