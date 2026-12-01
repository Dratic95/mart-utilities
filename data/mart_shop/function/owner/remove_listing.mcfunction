# mart_shop:owner/remove_listing - removes the listing (confirmed).

scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_shop:owner/load_listing
execute if score $ok mt.tmp matches 0 run return 0
execute if data storage mart:tmp shop{admin:0b} unless data storage mart:tmp lst{stock:0} run return run function mart_shop:owner/has_stock
data modify storage mart:tmp la set value {}
data modify storage mart:tmp la.slot set from storage mart:tmp lst.slot
function mart_shop:owner/remove_listing_slot with storage mart:tmp la
function mart_shop:util/save
function mart_shop:stall/refresh
scoreboard players reset @s mt.ctx_item
function mart:player/forget_prices
tellraw @s ["",{"nbt":"prefix.shop","storage":"mart:const","interpret":true},{"text":"Item removed from the shop.","color":"gray"}]
function mart_shop:owner/view
