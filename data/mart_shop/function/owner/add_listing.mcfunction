# mart_shop:owner/add_listing
# Builds the new listing from mart:tmp held and saves the shop.
# Input: $price, mart:tmp shop, mart:tmp held. Context: as the player.

execute store result score $count mt.tmp run data get storage mart:tmp held.count
data modify storage mart:tmp lst set value {buyback:0,limit:0,sold:[],stock:0,mark:""}
data modify storage mart:tmp lst.item set from storage mart:tmp held
data modify storage mart:tmp lst.item.count set value 1
data modify storage mart:tmp lst.iid set from storage mart:tmp held.id
data modify storage mart:tmp split set value {}
data modify storage mart:tmp split.id set from storage mart:tmp held.id
function mart:util/split_id
data modify storage mart:tmp lst.ns set from storage mart:tmp split.ns
data modify storage mart:tmp lst.path set from storage mart:tmp split.path
execute if data storage mart:tmp held.components."minecraft:custom_name" run data modify storage mart:tmp lst.mark set value " (renamed)"
execute if data storage mart:tmp held.components."minecraft:enchantments" run data modify storage mart:tmp lst.mark set value " (enchanted)"
execute if data storage mart:tmp held.components."minecraft:stored_enchantments" run data modify storage mart:tmp lst.mark set value " (enchanted)"
execute store result storage mart:tmp lst.price int 1 run scoreboard players get $price mt.tmp
# hint = largest stack size seen for this exact item (delivery never exceeds it)
execute store result storage mart:tmp lst.hint int 1 run scoreboard players get $count mt.tmp

# Slot number
execute store result score $slot mt.tmp run data get storage mart:tmp shop.next_slot
execute store result storage mart:tmp lst.slot int 1 run scoreboard players get $slot mt.tmp
execute store result storage mart:tmp shop.next_slot int 1 run scoreboard players add $slot mt.tmp 1
scoreboard players remove $slot mt.tmp 1

# Player shops: the held stack becomes stock (up to the stock cap).
scoreboard players set $take mt.tmp 0
execute if data storage mart:tmp shop{admin:0b} run function mart_shop:owner/take_held_as_stock

data modify storage mart:tmp shop.listings append from storage mart:tmp lst
function mart_shop:util/save
function mart_shop:stall/refresh

data modify storage mart:tmp msg set value {}
data modify storage mart:tmp msg.iid set from storage mart:tmp lst.iid
data modify storage mart:tmp msg.ns set from storage mart:tmp lst.ns
data modify storage mart:tmp msg.path set from storage mart:tmp lst.path
execute store result storage mart:tmp msg.price int 1 run scoreboard players get $price mt.tmp
execute store result storage mart:tmp msg.stock int 1 run scoreboard players get $take mt.tmp
execute store result storage mart:tmp msg.slot int 1 run scoreboard players get $slot mt.tmp
function mart_shop:owner/listed_msg with storage mart:tmp msg
