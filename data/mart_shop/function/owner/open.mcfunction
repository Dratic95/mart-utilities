# mart_shop:owner/open
# Opens the management menu of shop $sid (from "My shops").
# Context: as the player.

scoreboard players operation @s mt.ctx_shop = $sid mt.tmp
# Another shop: no listing or shown price carries over (review fix).
scoreboard players reset @s mt.ctx_item
function mart:player/forget_prices
scoreboard players set @s mt.page 1
scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_shop:util/load_ctx_managed
execute if score $ok mt.tmp matches 0 run return run scoreboard players reset @s mt.ctx_shop
function mart_shop:owner/view
