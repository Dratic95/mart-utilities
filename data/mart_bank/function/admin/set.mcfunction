# mart_bank:admin/set
# OP: /function mart_bank:admin/set {player:"Steve",amount:0}

$data modify storage mart:tmp adm set value {player:"$(player)"}
$scoreboard players set $amt mt.tmp $(amount)
function mart_bank:admin/lookup with storage mart:tmp adm
execute unless score $pid mt.tmp matches 1.. run return run function mart_bank:admin/unknown
execute unless score $amt mt.tmp matches 0.. run return run function mart_bank:admin/bad_amount
execute if score $amt mt.tmp > #bank.max mt.cfg run return run function mart_bank:admin/bad_amount

data modify storage mart:tmp bk set value {}
execute store result storage mart:tmp bk.id int 1 run scoreboard players get $pid mt.tmp
scoreboard players operation $bal mt.tmp = $amt mt.tmp
function mart_bank:api/put with storage mart:tmp bk
function mart_bank:admin/report
