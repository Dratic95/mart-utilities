# mart_shop:owner/listing_view
# Editing view of the loaded listing (mart:tmp shop + lst).

data modify storage mart:tmp lv set value {}
data modify storage mart:tmp lv.slot set from storage mart:tmp lst.slot
data modify storage mart:tmp lv.iid set from storage mart:tmp lst.iid
data modify storage mart:tmp lv.ns set from storage mart:tmp lst.ns
data modify storage mart:tmp lv.path set from storage mart:tmp lst.path
data modify storage mart:tmp lv.mark set from storage mart:tmp lst.mark
data modify storage mart:tmp lv.price set from storage mart:tmp lst.price
data modify storage mart:tmp lv.stock set from storage mart:tmp lst.stock
data modify storage mart:tmp lv.buyback set from storage mart:tmp lst.buyback
data modify storage mart:tmp lv.limit set from storage mart:tmp lst.limit
data modify storage mart:tmp lv.per set from storage mart:tmp lst.per
function mart_shop:util/per_text with storage mart:tmp lv
data modify storage mart:tmp lv.ut set from storage mart:tmp ps.ut
execute store result storage mart:tmp lv.max int 1 run scoreboard players get #shop.stock mt.cfg
execute store result storage mart:tmp lv.window int 1 run scoreboard players get #shop.window_s mt.cfg
execute store result score $c mt.tmp run data get storage mart:tmp shop.id
scoreboard players add $c mt.tmp 20200000
execute store result storage mart:tmp lv.back int 1 run scoreboard players get $c mt.tmp

function mart_shop:owner/listing_head with storage mart:tmp lv
execute if data storage mart:tmp shop{admin:0b} run function mart_shop:owner/listing_player with storage mart:tmp lv
execute if data storage mart:tmp shop{admin:1b} run function mart_shop:owner/listing_admin with storage mart:tmp lv
