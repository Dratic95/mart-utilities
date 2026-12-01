# Seller side of a player-shop sale: history, and a message if online or a
# note for their next join if not. Input: $own, $pay, $sid, $qty.

scoreboard players operation $pid mt.tmp = $own mt.tmp
scoreboard players set $kind mt.tmp 5
scoreboard players operation $amt mt.tmp = $pay mt.tmp
scoreboard players operation $other mt.tmp = $sid mt.tmp
function mart_bank:api/log

scoreboard players set $online mt.tmp 0
execute as @a if score @s mt.id = $own mt.tmp run scoreboard players set $online mt.tmp 1
tag @s add mt.buyer
data modify storage mart:tmp msg set value {}
data modify storage mart:tmp msg.iid set from storage mart:tmp lst.iid
data modify storage mart:tmp msg.ns set from storage mart:tmp lst.ns
data modify storage mart:tmp msg.path set from storage mart:tmp lst.path
execute store result storage mart:tmp msg.qty int 1 run scoreboard players get $qty mt.tmp
execute store result storage mart:tmp msg.pay int 1 run scoreboard players get $pay mt.tmp
execute store result storage mart:tmp msg.sid int 1 run scoreboard players get $sid mt.tmp
execute as @a if score @s mt.id = $own mt.tmp run function mart_shop:customer/sold_msg with storage mart:tmp msg
tag @s remove mt.buyer
scoreboard players operation $pid mt.tmp = $own mt.tmp
scoreboard players operation $amt mt.tmp = $pay mt.tmp
execute if score $online mt.tmp matches 0 if score $pay mt.tmp matches 1.. run function mart_bank:api/offline_income
