# Buyer confirmation. Input: $qty, $pay, $cval, $cserial, lst.

data modify storage mart:tmp msg set value {}
data modify storage mart:tmp msg.iid set from storage mart:tmp lst.iid
data modify storage mart:tmp msg.ns set from storage mart:tmp lst.ns
data modify storage mart:tmp msg.path set from storage mart:tmp lst.path
execute store result storage mart:tmp msg.qty int 1 run scoreboard players get $qty mt.tmp
execute store result storage mart:tmp msg.pay int 1 run scoreboard players get $pay mt.tmp
function mart_shop:customer/bought_msg_show with storage mart:tmp msg
execute if score $cserial mt.tmp matches 1.. run tellraw @s ["",{"text":"  Your coupon took ","color":"gray"},{"score":{"name":"$cval","objective":"mt.tmp"},"color":"green"},{"text":" MB off (coupons are used up even if worth more than the price).","color":"gray"}]
playsound minecraft:entity.villager.yes player @s ~ ~ ~ 0.6 1.2
