# mart_shop:owner/listing_open
# Opens listing $slot of @s's current shop for editing.

scoreboard players operation @s mt.ctx_item = $slot mt.tmp
function mart:player/forget_prices
scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_shop:owner/load_listing
execute if score $ok mt.tmp matches 1 run function mart_shop:owner/listing_view
