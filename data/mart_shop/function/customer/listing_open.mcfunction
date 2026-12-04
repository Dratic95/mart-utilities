# mart_shop:customer/listing_open
# Shows one listing to a buyer, with their personal price. Input: $slot.

scoreboard players operation $sid mt.tmp = @s mt.ctx_shop
execute unless score $sid mt.tmp matches 1.. run return run function mart:util/stale
scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_shop:util/load
execute if score $ok mt.tmp matches 0 run return run function mart:util/stale
execute store result score $ok mt.tmp run function mart_shop:util/load_listing
execute if score $ok mt.tmp matches 0 run return run function mart:util/stale
scoreboard players operation @s mt.ctx_item = $slot mt.tmp

# Personal unit price after any discount the owner gave this player.
execute store result score $price mt.tmp run data get storage mart:tmp lst.price
function mart_shop:customer/unit_price
# Remember what this buyer was shown: a buy is never charged more per item,
# and a sale to an admin shop never paid less (stress fix, bait-and-switch).
scoreboard players operation @s mt.ctx_price = $unit mt.tmp
execute store result score @s mt.ctx_bb run data get storage mart:tmp lst.buyback
# ...and for that many items (bundle size).
execute store result score @s mt.ctx_per run data get storage mart:tmp lst.per

data modify storage mart:tmp lv set value {}
data modify storage mart:tmp lv.iid set from storage mart:tmp lst.iid
data modify storage mart:tmp lv.ns set from storage mart:tmp lst.ns
data modify storage mart:tmp lv.path set from storage mart:tmp lst.path
data modify storage mart:tmp lv.mark set from storage mart:tmp lst.mark
data modify storage mart:tmp lv.price set from storage mart:tmp lst.price
data modify storage mart:tmp lv.stock set from storage mart:tmp lst.stock
data modify storage mart:tmp lv.buyback set from storage mart:tmp lst.buyback
data modify storage mart:tmp lv.limit set from storage mart:tmp lst.limit
execute store result storage mart:tmp lv.unit int 1 run scoreboard players get $unit mt.tmp
execute store result storage mart:tmp lv.pct int 1 run scoreboard players get $dpct mt.tmp
data modify storage mart:tmp lv.per set from storage mart:tmp lst.per
function mart_shop:util/per_text with storage mart:tmp lv
data modify storage mart:tmp lv.ut set from storage mart:tmp ps.ut
# Bundles: [Buy 1] is one bundle; the second button buys as many bundles as
# fit in one purchase (max_buy items, at least one bundle).
execute store result score $per mt.tmp run data get storage mart:tmp lst.per
scoreboard players operation $bmax mt.tmp = #shop.buy mt.cfg
scoreboard players operation $bmax mt.tmp /= $per mt.tmp
execute if score $bmax mt.tmp matches ..0 run scoreboard players set $bmax mt.tmp 1
execute store result storage mart:tmp lv.bmax int 1 run scoreboard players get $bmax mt.tmp
scoreboard players operation $c mt.tmp = $bmax mt.tmp
scoreboard players operation $c mt.tmp *= $per mt.tmp
execute store result storage mart:tmp lv.bmaxi int 1 run scoreboard players get $c mt.tmp
scoreboard players operation $c mt.tmp = $bmax mt.tmp
scoreboard players add $c mt.tmp 21300000
execute store result storage mart:tmp lv.bcode int 1 run scoreboard players get $c mt.tmp
function mart_shop:customer/listing_head with storage mart:tmp lv

execute if score $price mt.tmp matches 1.. if score $dtype mt.tmp matches 1 run function mart_shop:customer/listing_discount with storage mart:tmp lv
execute if score $price mt.tmp matches 1.. if score $dtype mt.tmp matches 2 run tellraw @s ["",{"text":"  The owner made this free for you!","color":"green"}]
execute if score $price mt.tmp matches 1.. if data storage mart:tmp shop{admin:0b} run function mart_shop:customer/listing_stock with storage mart:tmp lv
execute if score $price mt.tmp matches 1.. if score $per mt.tmp matches 2.. run function mart_shop:customer/listing_buy_bundles with storage mart:tmp lv
execute if score $price mt.tmp matches 1.. if score $per mt.tmp matches 1 run tellraw @s ["",{"text":"  "},{"text":"[Buy 1]","color":"green","clickEvent":{"action":"run_command","value":"/trigger mt.click set 21300001"}},{"text":" "},{"text":"[Buy 8]","color":"green","clickEvent":{"action":"run_command","value":"/trigger mt.click set 21300008"}},{"text":" "},{"text":"[Buy 64]","color":"green","clickEvent":{"action":"run_command","value":"/trigger mt.click set 21300064"}},{"text":" "},{"text":"[Custom]","color":"yellow","clickEvent":{"action":"run_command","value":"/trigger mt.click set 21400000"},"hoverEvent":{"action":"show_text","contents":"Type an exact amount"}}]
execute if data storage mart:tmp shop{admin:1b} unless data storage mart:tmp lst{buyback:0} run function mart_shop:customer/listing_sell with storage mart:tmp lv
tellraw @s ["",{"text":"  "},{"text":"[Back to shop]","color":"gray","clickEvent":{"action":"run_command","value":"/trigger mt.click set 22200000"}}]
