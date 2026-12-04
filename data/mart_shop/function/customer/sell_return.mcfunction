# mart_shop:customer/sell_return
# Gives back $rem items that didn't make a whole bundle (customer/sell).
# Context: as/at the seller.

data modify storage mart:tmp tpl set from storage mart:tmp lst.item
execute store result score $hint mt.tmp run data get storage mart:tmp lst.hint
scoreboard players operation $give mt.tmp = $rem mt.tmp
function mart_shop:inv/deliver
