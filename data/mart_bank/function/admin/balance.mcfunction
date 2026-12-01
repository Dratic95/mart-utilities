# mart_bank:admin/balance
# OP: /function mart_bank:admin/balance {player:"Steve"}

$data modify storage mart:tmp adm set value {player:"$(player)"}
function mart_bank:admin/lookup with storage mart:tmp adm
execute unless score $pid mt.tmp matches 1.. run return run function mart_bank:admin/unknown
function mart_bank:admin/report
