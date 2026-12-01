# Stores the seller's running total for this window.

scoreboard players operation $sold mt.tmp += $got mt.tmp
data modify storage mart:tmp sr set value {}
data modify storage mart:tmp sr.id set from storage mart:tmp shop.id
data modify storage mart:tmp sr.slot set from storage mart:tmp lst.slot
execute store result storage mart:tmp sr.p int 1 run scoreboard players get $me mt.tmp
execute store result storage mart:tmp sr.n int 1 run scoreboard players get $sold mt.tmp
execute store result storage mart:tmp sr.until int 1 run scoreboard players get $until mt.tmp
function mart_shop:customer/sell_record_write with storage mart:tmp sr
