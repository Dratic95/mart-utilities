# mart_shop:owner/set_buyback - Input: $num (0 = stop buying, else 1..max_price).

scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_shop:owner/load_listing
execute if score $ok mt.tmp matches 0 run return 0
execute unless data storage mart:tmp shop{admin:1b} run return run function mart:util/stale
execute unless score $num mt.tmp matches 0.. run return run function mart:util/stale
execute if score $num mt.tmp > #shop.price mt.cfg run return run tellraw @s ["",{"nbt":"prefix.shop","storage":"mart:const","interpret":true},{"text":"The highest allowed price is ","color":"red"},{"score":{"name":"#shop.price","objective":"mt.cfg"},"color":"white"},{"text":" MB.","color":"red"}]
execute store result storage mart:tmp lst.buyback int 1 run scoreboard players get $num mt.tmp
function mart_shop:util/save_listing
function mart_shop:owner/listing_view
