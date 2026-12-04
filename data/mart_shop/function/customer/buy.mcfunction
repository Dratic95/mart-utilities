# mart_shop:customer/buy
# -----------------------------------------------------------------------------
# Buys $qty bundles of @s's current listing (a bundle is lst.per items; 1 for
# most listings). Order of work:
#   checks (context, distance, stock, price) -> personal discount -> off-hand
#   coupon -> payment (all or nothing) -> coupon used up -> stock -> items.
# Money moves before items, and nothing is handed over if payment fails.
# Context: as/at the buyer.
# -----------------------------------------------------------------------------

execute unless score $qty mt.tmp matches 1.. run return run tellraw @s ["",{"nbt":"prefix.shop","storage":"mart:const","interpret":true},{"text":"You need to buy at least 1.","color":"red"}]
execute if score $qty mt.tmp > #shop.buy mt.cfg run return run tellraw @s ["",{"nbt":"prefix.shop","storage":"mart:const","interpret":true},{"text":"You can buy at most ","color":"red"},{"score":{"name":"#shop.buy","objective":"mt.cfg"},"color":"white"},{"text":" at once.","color":"red"}]
scoreboard players operation $sid mt.tmp = @s mt.ctx_shop
scoreboard players operation $slot mt.tmp = @s mt.ctx_item
execute unless score $sid mt.tmp matches 1.. run return run function mart:util/stale
execute unless score $slot mt.tmp matches 1.. run return run function mart:util/stale
scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_shop:util/load
execute if score $ok mt.tmp matches 0 run return run function mart:util/stale
execute store result score $ok mt.tmp run function mart_shop:util/load_listing
execute if score $ok mt.tmp matches 0 run return run function mart:util/stale
execute store result score $ok mt.tmp run function mart_shop:util/near_stall with storage mart:config settings.shop
execute if score $ok mt.tmp matches 0 run return run tellraw @s ["",{"nbt":"prefix.shop","storage":"mart:const","interpret":true},{"text":"Move closer to the stall to buy.","color":"red"}]

scoreboard players operation $me mt.tmp = @s mt.id
execute store result score $own mt.tmp run data get storage mart:tmp shop.owner
execute if data storage mart:tmp shop{admin:0b} if score $own mt.tmp = $me mt.tmp run return run tellraw @s ["",{"nbt":"prefix.shop","storage":"mart:const","interpret":true},{"text":"You can't buy from your own shop. Use Take out in the manage menu.","color":"red"}]
execute store result score $price mt.tmp run data get storage mart:tmp lst.price
execute if score $price mt.tmp matches ..0 run return run tellraw @s ["",{"nbt":"prefix.shop","storage":"mart:const","interpret":true},{"text":"This item isn't for sale.","color":"red"}]
# Bundles: $items = $qty x per. At most max_buy items at once, but one bundle
# is always allowed ($qty is already capped at max_buy, so this can't overflow).
execute store result score $per mt.tmp run data get storage mart:tmp lst.per
execute unless score $per mt.tmp matches 1.. run scoreboard players set $per mt.tmp 1
scoreboard players operation $items mt.tmp = $qty mt.tmp
scoreboard players operation $items mt.tmp *= $per mt.tmp
scoreboard players operation $bmax mt.tmp = #shop.buy mt.cfg
scoreboard players operation $bmax mt.tmp /= $per mt.tmp
execute if score $bmax mt.tmp matches ..0 run scoreboard players set $bmax mt.tmp 1
execute if score $qty mt.tmp matches 2.. if score $items mt.tmp > #shop.buy mt.cfg run return run tellraw @s ["",{"nbt":"prefix.shop","storage":"mart:const","interpret":true},{"text":"You can buy at most ","color":"red"},{"score":{"name":"$bmax","objective":"mt.tmp"},"color":"white"},{"text":" bundle(s) at once.","color":"red"}]
execute store result score $stock mt.tmp run data get storage mart:tmp lst.stock
execute if data storage mart:tmp shop{admin:0b} if score $items mt.tmp > $stock mt.tmp run return run tellraw @s ["",{"nbt":"prefix.shop","storage":"mart:const","interpret":true},{"text":"Only ","color":"red"},{"score":{"name":"$stock","objective":"mt.tmp"},"color":"white"},{"text":" left in stock.","color":"red"}]

# Price: personal discount first (unit price, rounded up), then the coupon.
function mart_shop:customer/unit_price
# Never more than the unit price this buyer was shown (stress fix: the owner
# could raise the price between the menu and the click).
execute unless score @s mt.ctx_price matches 0.. run return run function mart:util/stale
execute if score $unit mt.tmp > @s mt.ctx_price run return run function mart_shop:customer/price_changed
# ...and for the same number of items (the owner could change the bundle size).
execute unless score @s mt.ctx_per = $per mt.tmp run return run function mart_shop:customer/price_changed
scoreboard players operation $total mt.tmp = $unit mt.tmp
scoreboard players operation $total mt.tmp *= $qty mt.tmp
scoreboard players set $cserial mt.tmp 0
scoreboard players set $cval mt.tmp 0
scoreboard players set $cbad mt.tmp 0
scoreboard players set $ckind mt.tmp 1
scoreboard players operation $cowner mt.tmp = $own mt.tmp
scoreboard players operation $ctarget mt.tmp = $sid mt.tmp
execute if score $total mt.tmp matches 1.. run function mart_deals:coupon/check
execute if score $cbad mt.tmp matches 1.. run return run function mart_deals:coupon/bad_msg
scoreboard players operation $pay mt.tmp = $total mt.tmp
scoreboard players operation $pay mt.tmp -= $cval mt.tmp
execute if score $pay mt.tmp matches ..-1 run scoreboard players set $pay mt.tmp 0

# Payment (all or nothing)
scoreboard players operation $amt mt.tmp = $pay mt.tmp
scoreboard players set $ok mt.tmp 1
scoreboard players set $why mt.tmp 0
execute if data storage mart:tmp shop{admin:1b} run scoreboard players operation $pid mt.tmp = $me mt.tmp
execute if data storage mart:tmp shop{admin:1b} store result score $ok mt.tmp run function mart_bank:api/debit
execute if data storage mart:tmp shop{admin:1b} if score $ok mt.tmp matches 0 run scoreboard players set $why mt.tmp 1
scoreboard players operation $from mt.tmp = $me mt.tmp
scoreboard players operation $to mt.tmp = $own mt.tmp
execute if data storage mart:tmp shop{admin:0b} store result score $ok mt.tmp run function mart_bank:api/transfer
execute if score $ok mt.tmp matches 0 if score $why mt.tmp matches 1 run return run tellraw @s ["",{"nbt":"prefix.shop","storage":"mart:const","interpret":true},{"text":"You don't have enough Mart Bucks. This costs ","color":"red"},{"score":{"name":"$pay","objective":"mt.tmp"},"color":"white"},{"text":" MB.","color":"red"}]
execute if score $ok mt.tmp matches 0 run return run tellraw @s ["",{"nbt":"prefix.shop","storage":"mart:const","interpret":true},{"text":"The shop owner can't receive any more Mart Bucks right now (balance limit).","color":"red"}]

# Paid: use up the coupon, update stock, hand over the items. From here on
# $qty counts items, not bundles (stock, delivery, messages).
scoreboard players operation $qty mt.tmp = $items mt.tmp
execute if score $cserial mt.tmp matches 1.. run function mart_deals:coupon/consume
execute if data storage mart:tmp shop{admin:0b} run function mart_shop:customer/take_stock
data modify storage mart:tmp tpl set from storage mart:tmp lst.item
execute store result score $hint mt.tmp run data get storage mart:tmp lst.hint
scoreboard players operation $give mt.tmp = $qty mt.tmp
function mart_shop:inv/deliver

# History and messages
scoreboard players operation $pid mt.tmp = $me mt.tmp
scoreboard players set $kind mt.tmp 4
scoreboard players operation $amt mt.tmp = $pay mt.tmp
scoreboard players operation $other mt.tmp = $sid mt.tmp
function mart_bank:api/log
execute if data storage mart:tmp shop{admin:0b} run function mart_shop:customer/pay_owner_log
function mart_shop:customer/bought_msg
