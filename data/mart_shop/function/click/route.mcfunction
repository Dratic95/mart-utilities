# mart_shop:click/route
# Routes shop menu clicks. Input: $act (200-299), $arg. Context: as/at the player.

execute if score $act mt.tmp matches 200 run return run function mart_shop:owner/my_shops
execute if score $act mt.tmp matches 201 run return run function mart_shop:owner/create
execute if score $act mt.tmp matches 202 run scoreboard players operation $sid mt.tmp = $arg mt.tmp
execute if score $act mt.tmp matches 202 run return run function mart_shop:owner/open

scoreboard players operation $slot mt.tmp = $arg mt.tmp
execute if score $act mt.tmp matches 203 run return run function mart_shop:owner/listing_open
execute if score $act mt.tmp matches 204 run return run function mart_shop:owner/restock_hand
execute if score $act mt.tmp matches 205 run return run function mart_shop:owner/restock_inv
execute if score $act mt.tmp matches 206 run scoreboard players operation $n mt.tmp = $arg mt.tmp
execute if score $act mt.tmp matches 206 run return run function mart_shop:owner/unstock
execute if score $act mt.tmp matches 208 run return run function mart_shop:owner/ask_price
execute if score $act mt.tmp matches 209 run return run function mart_shop:owner/remove_ask
execute if score $act mt.tmp matches 210 run return run function mart_shop:owner/close_ask
execute if score $act mt.tmp matches 211 run return run function mart_shop:owner/close
execute if score $act mt.tmp matches 212 run return run function mart_shop:customer/listing_open
execute if score $act mt.tmp matches 213 run scoreboard players operation $qty mt.tmp = $arg mt.tmp
execute if score $act mt.tmp matches 213 run return run function mart_shop:customer/buy
execute if score $act mt.tmp matches 214 run return run function mart_shop:customer/ask_qty
execute if score $act mt.tmp matches 215 run scoreboard players operation $qty mt.tmp = $arg mt.tmp
execute if score $act mt.tmp matches 215 run return run function mart_shop:customer/sell
execute if score $act mt.tmp matches 216 run return run function mart_shop:owner/ask_buyback
execute if score $act mt.tmp matches 217 run scoreboard players operation @s mt.page = $arg mt.tmp
execute if score $act mt.tmp matches 217 run return run function mart_shop:customer/view
execute if score $act mt.tmp matches 218 run scoreboard players operation @s mt.page = $arg mt.tmp
execute if score $act mt.tmp matches 218 run return run function mart_shop:owner/view_ctx
execute if score $act mt.tmp matches 219 run return run function mart_shop:owner/ask_limit
execute if score $act mt.tmp matches 220 run return run function mart_shop:owner/relocate
execute if score $act mt.tmp matches 221 run return run function mart_shop:owner/remove_listing
execute if score $act mt.tmp matches 222 run return run function mart_shop:customer/view
execute if score $act mt.tmp matches 223 run scoreboard players set $num mt.tmp 0
execute if score $act mt.tmp matches 223 run return run function mart_shop:owner/set_buyback
execute if score $act mt.tmp matches 224 run scoreboard players set $num mt.tmp 0
execute if score $act mt.tmp matches 224 run return run function mart_shop:owner/set_admin_price
execute if score $act mt.tmp matches 225 run scoreboard players set $num mt.tmp 0
execute if score $act mt.tmp matches 225 run return run function mart_shop:owner/set_limit
execute if score $act mt.tmp matches 226 run return run function mart_shop:owner/rename
execute if score $act mt.tmp matches 227 run return run function mart_shop:owner/clear_name
execute if score $act mt.tmp matches 228 run return run function mart_shop:owner/ask_per

function mart:util/stale
