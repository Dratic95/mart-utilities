# mart_shop:owner/set_per
# Sets how many items the listing's price buys (and, for admin shops, what the
# buy-back pays for). Input: $num (1..max_stock). Buyers who had the item open
# are shown the change instead of buying at the old amount (mt.ctx_per).

scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_shop:owner/load_listing
execute if score $ok mt.tmp matches 0 run return 0
execute unless score $num mt.tmp matches 1.. run return run tellraw @s ["",{"nbt":"prefix.shop","storage":"mart:const","interpret":true},{"text":"The amount must be at least 1.","color":"red"}]
execute if score $num mt.tmp > #shop.stock mt.cfg run return run tellraw @s ["",{"nbt":"prefix.shop","storage":"mart:const","interpret":true},{"text":"The amount can be at most ","color":"red"},{"score":{"name":"#shop.stock","objective":"mt.cfg"},"color":"white"},{"text":" (the stock limit).","color":"red"}]
execute store result storage mart:tmp lst.per int 1 run scoreboard players get $num mt.tmp
function mart_shop:util/save_listing
function mart_shop:owner/listing_view
