# mart_deals:coupon/consume
# Uses up the checked coupon: removed from the registry and from the
# off-hand. Input: $cserial. Context: as the buyer.

data modify storage mart:tmp cq set value {}
execute store result storage mart:tmp cq.serial int 1 run scoreboard players get $cserial mt.tmp
function mart_deals:coupon/consume_serial with storage mart:tmp cq
item replace entity @s weapon.offhand with minecraft:air
