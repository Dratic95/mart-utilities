# mart_shop:owner/close - closes the shop (confirmed).

scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_shop:util/load_ctx_managed
execute if score $ok mt.tmp matches 0 run return 0
execute if data storage mart:tmp shop{admin:0b} if function mart_shop:owner/any_stock run return run function mart_shop:owner/has_stock
function mart_shop:stall/remove
data modify storage mart:tmp sa set value {}
data modify storage mart:tmp sa.id set from storage mart:tmp shop.id
function mart_shop:owner/delete_record with storage mart:tmp sa
scoreboard players reset @s mt.ctx_shop
scoreboard players reset @s mt.ctx_item
function mart:player/forget_prices
tellraw @s ["",{"nbt":"prefix.shop","storage":"mart:const","interpret":true},{"text":"Shop #","color":"gray"},{"nbt":"sa.id","storage":"mart:tmp","color":"white"},{"text":" closed.","color":"gray"}]
