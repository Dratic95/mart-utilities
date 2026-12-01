# mart_deals:coupon/create
# -----------------------------------------------------------------------------
# Final step: registers a new serial and gives the owner the coupon item.
# The item only carries the serial; value, owner, scope and expiry live in
# the registry, so a copied or edited item is worthless.
# Input: $v (expiry choice 0..3). Context: as the owner.
# -----------------------------------------------------------------------------

scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_deals:target/load
execute if score $ok mt.tmp matches 0 run return 0
execute unless score $v mt.tmp matches 0..3 run return run function mart:util/stale
execute unless score @s mt.w_v matches 1.. run return run function mart:util/stale
execute unless score @s mt.w_scope matches 0..1 run return run function mart:util/stale

# Limit of active coupons per owner (expired ones are pruned first).
function mart_deals:coupon/prune
data modify storage mart:tmp cnt set from storage mart_deals:data coupons
data modify storage mart:tmp cq set value {}
data modify storage mart:tmp cq.owner set from storage mart:tmp tg.owner
scoreboard players set $n mt.tmp 0
execute store result score $n mt.tmp run function mart_deals:coupon/count_owner with storage mart:tmp cq
data remove storage mart:tmp cnt
execute if score $n mt.tmp >= #shop.coupons mt.cfg run return run tellraw @s ["",{"nbt":"prefix.deals","storage":"mart:const","interpret":true},{"text":"You already have ","color":"red"},{"score":{"name":"#shop.coupons","objective":"mt.cfg"},"color":"white"},{"text":" active coupons (the limit). Old ones free up once used or expired.","color":"red"}]

# Build the record
execute store result score $serial mt.tmp run data get storage mart_deals:data next_serial
scoreboard players operation $next mt.tmp = $serial mt.tmp
scoreboard players add $next mt.tmp 1
execute store result storage mart_deals:data next_serial int 1 run scoreboard players get $next mt.tmp
data modify storage mart:tmp cg set value {until:0,scope:0,exp:"never"}
execute store result storage mart:tmp cg.serial int 1 run scoreboard players get $serial mt.tmp
execute store result storage mart:tmp cg.kind int 1 run scoreboard players get @s mt.w_kind
data modify storage mart:tmp cg.owner set from storage mart:tmp tg.owner
execute store result storage mart:tmp cg.value int 1 run scoreboard players get @s mt.w_v
execute if score @s mt.w_scope matches 1 store result storage mart:tmp cg.scope int 1 run scoreboard players get @s mt.w_id
scoreboard players operation $until mt.tmp = #now mt.tmp
execute if score $v mt.tmp matches 1 run scoreboard players add $until mt.tmp 1728000
execute if score $v mt.tmp matches 2 run scoreboard players add $until mt.tmp 12096000
execute if score $v mt.tmp matches 3 run scoreboard players add $until mt.tmp 51840000
execute if score $v mt.tmp matches 1..3 store result storage mart:tmp cg.until int 1 run scoreboard players get $until mt.tmp
execute if score $v mt.tmp matches 1 run data modify storage mart:tmp cg.exp set value "after 1 day of server time"
execute if score $v mt.tmp matches 2 run data modify storage mart:tmp cg.exp set value "after 7 days of server time"
execute if score $v mt.tmp matches 3 run data modify storage mart:tmp cg.exp set value "after 30 days of server time"
data modify storage mart_deals:data coupons append value {}
data modify storage mart_deals:data coupons[-1].serial set from storage mart:tmp cg.serial
data modify storage mart_deals:data coupons[-1].kind set from storage mart:tmp cg.kind
data modify storage mart_deals:data coupons[-1].owner set from storage mart:tmp cg.owner
data modify storage mart_deals:data coupons[-1].scope set from storage mart:tmp cg.scope
data modify storage mart_deals:data coupons[-1].value set from storage mart:tmp cg.value
data modify storage mart_deals:data coupons[-1].until set from storage mart:tmp cg.until

# "Where" line for the lore, then the item itself.
execute if score @s mt.w_kind matches 1 if score @s mt.w_scope matches 1 run function mart_deals:coupon/where_one with storage mart:tmp cg
execute if score @s mt.w_kind matches 2 if score @s mt.w_scope matches 1 run function mart_deals:coupon/where_one_area with storage mart:tmp cg
execute if score @s mt.w_kind matches 1 if score @s mt.w_scope matches 0 if data storage mart:tmp cg{owner:0} run data modify storage mart:tmp cg.where set value "Valid at every admin shop"
execute if score @s mt.w_kind matches 1 if score @s mt.w_scope matches 0 unless data storage mart:tmp cg{owner:0} run function mart_deals:coupon/where_all with storage mart:tmp cg
execute if score @s mt.w_kind matches 2 if score @s mt.w_scope matches 0 run function mart_deals:coupon/where_all_area with storage mart:tmp cg
function mart_deals:coupon/give with storage mart:tmp cg

scoreboard players reset @s mt.w_v
scoreboard players reset @s mt.w_scope
tellraw @s ["",{"nbt":"prefix.deals","storage":"mart:const","interpret":true},{"text":"Coupon created (serial ","color":"gray"},{"score":{"name":"$serial","objective":"mt.tmp"},"color":"white"},{"text":"). Hand it to anyone; it works once, from the off-hand.","color":"gray"}]
