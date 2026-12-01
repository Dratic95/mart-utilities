# Subtracts $qty from the stored listing's stock.

scoreboard players operation $stock mt.tmp -= $qty mt.tmp
data modify storage mart:tmp sv set value {}
data modify storage mart:tmp sv.id set from storage mart:tmp shop.id
data modify storage mart:tmp sv.slot set from storage mart:tmp lst.slot
function mart_shop:customer/take_stock_write with storage mart:tmp sv
