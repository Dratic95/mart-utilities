# mart_bank:api/offline_income
# Remembers money that reached an offline player so they hear about it on
# their next join. Input: $pid, $amt.

data modify storage mart:tmp oi set value {}
execute store result storage mart:tmp oi.id int 1 run scoreboard players get $pid mt.tmp
function mart_bank:api/offline_income_add with storage mart:tmp oi
