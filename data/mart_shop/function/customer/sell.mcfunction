# mart_shop:customer/sell
# -----------------------------------------------------------------------------
# Sells up to $qty (0 = all) matching items to an admin shop's buy-back.
# The amount is capped by the per-player limit and by the seller's balance
# cap BEFORE any item is taken, so nobody loses items for nothing.
# Context: as/at the seller.
# -----------------------------------------------------------------------------

execute unless score $qty mt.tmp matches 0.. run return run function mart:util/stale
scoreboard players operation $sid mt.tmp = @s mt.ctx_shop
scoreboard players operation $slot mt.tmp = @s mt.ctx_item
execute unless score $sid mt.tmp matches 1.. run return run function mart:util/stale
execute unless score $slot mt.tmp matches 1.. run return run function mart:util/stale
scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_shop:util/load
execute if score $ok mt.tmp matches 0 run return run function mart:util/stale
execute unless data storage mart:tmp shop{admin:1b} run return run function mart:util/stale
execute store result score $ok mt.tmp run function mart_shop:util/load_listing
execute if score $ok mt.tmp matches 0 run return run function mart:util/stale
execute store result score $bb mt.tmp run data get storage mart:tmp lst.buyback
execute unless score @s mt.ctx_bb matches 0.. run return run function mart:util/stale
execute if score $bb mt.tmp matches 1.. if score $bb mt.tmp < @s mt.ctx_bb run return run function mart_shop:customer/price_changed
execute if score $bb mt.tmp matches ..0 run return run tellraw @s ["",{"nbt":"prefix.shop","storage":"mart:const","interpret":true},{"text":"This shop doesn't buy that item.","color":"red"}]
execute store result score $ok mt.tmp run function mart_shop:util/near_stall with storage mart:config settings.shop
execute if score $ok mt.tmp matches 0 run return run tellraw @s ["",{"nbt":"prefix.shop","storage":"mart:const","interpret":true},{"text":"Move closer to the stall to sell.","color":"red"}]

scoreboard players operation $me mt.tmp = @s mt.id
scoreboard players operation $max mt.tmp = $qty mt.tmp
execute if score $max mt.tmp matches 0 run scoreboard players set $max mt.tmp 100000

# Per-player limit for this listing (resets each window)
execute store result score $limit mt.tmp run data get storage mart:tmp lst.limit
scoreboard players set $sold mt.tmp 0
scoreboard players operation $until mt.tmp = #now mt.tmp
scoreboard players operation $until mt.tmp += #shop.window mt.cfg
execute if score $limit mt.tmp matches 1.. run function mart_shop:customer/sell_limit
execute if score $limit mt.tmp matches 1.. if score $max mt.tmp matches ..0 run return run tellraw @s ["",{"nbt":"prefix.shop","storage":"mart:const","interpret":true},{"text":"You've sold as many as this shop takes for now. Try again later.","color":"red"}]

# Never take more items than the seller's balance can hold.
function mart_bank:api/self_balance
scoreboard players operation $room mt.tmp = #bank.max mt.cfg
scoreboard players operation $room mt.tmp -= $bal mt.tmp
scoreboard players operation $room mt.tmp /= $bb mt.tmp
execute if score $max mt.tmp > $room mt.tmp run scoreboard players operation $max mt.tmp = $room mt.tmp
execute if score $max mt.tmp matches ..0 run return run tellraw @s ["",{"nbt":"prefix.shop","storage":"mart:const","interpret":true},{"text":"Your balance is at the limit, so you can't sell right now.","color":"red"}]

data modify storage mart:tmp tpl set from storage mart:tmp lst.item
data remove storage mart:tmp tpl.count
function mart_shop:inv/collect
execute if score $got mt.tmp matches 0 run return run tellraw @s ["",{"nbt":"prefix.shop","storage":"mart:const","interpret":true},{"text":"You aren't carrying any items that match exactly.","color":"red"}]

scoreboard players operation $amt mt.tmp = $got mt.tmp
scoreboard players operation $amt mt.tmp *= $bb mt.tmp
scoreboard players operation $pid mt.tmp = $me mt.tmp
function mart_bank:api/credit
scoreboard players set $kind mt.tmp 9
scoreboard players operation $other mt.tmp = $sid mt.tmp
function mart_bank:api/log
execute if score $limit mt.tmp matches 1.. run function mart_shop:customer/sell_record

tellraw @s ["",{"nbt":"prefix.shop","storage":"mart:const","interpret":true},{"text":"Sold ","color":"gray"},{"score":{"name":"$got","objective":"mt.tmp"},"color":"white"},{"text":" for ","color":"gray"},{"score":{"name":"$amt","objective":"mt.tmp"},"color":"yellow"},{"text":" MB.","color":"gray"}]
playsound minecraft:entity.experience_orb.pickup player @s ~ ~ ~ 0.6 1.2
