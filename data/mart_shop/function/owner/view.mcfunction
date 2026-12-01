# mart_shop:owner/view
# Management menu for the loaded shop (mart:tmp shop), page mt.page.
# Context: as the player.

data modify storage mart:tmp hd set value {}
data modify storage mart:tmp hd.id set from storage mart:tmp shop.id
data modify storage mart:tmp hd.dn set from storage mart:tmp shop.dn
data modify storage mart:tmp hd.x set from storage mart:tmp shop.x
data modify storage mart:tmp hd.y set from storage mart:tmp shop.y
data modify storage mart:tmp hd.z set from storage mart:tmp shop.z
function mart_shop:owner/view_header with storage mart:tmp hd

scoreboard players set $owner_view mt.tmp 1
function mart_shop:util/page_render

tellraw @s ["",{"text":"  "},{"text":"[Deals]","color":"yellow","clickEvent":{"action":"run_command","value":"/trigger mt.click set 30000001"},"hoverEvent":{"action":"show_text","contents":"Coupons and per-player discounts"}},{"text":" "},{"text":"[Customer view]","color":"aqua","clickEvent":{"action":"run_command","value":"/trigger mt.click set 22200000"},"hoverEvent":{"action":"show_text","contents":"See the shop the way buyers do"}},{"text":" "},{"text":"[Move stall here]","color":"gray","clickEvent":{"action":"run_command","value":"/trigger mt.click set 22000000"},"hoverEvent":{"action":"show_text","contents":"Moves the stall to the spot in front of you"}},{"text":" "},{"text":"[Rename]","color":"yellow","clickEvent":{"action":"run_command","value":"/trigger mt.click set 22600000"},"hoverEvent":{"action":"show_text","contents":"Rename any item in an anvil, hold it, then click here. The item isn't used up."}},{"text":" "},{"text":"[Close shop]","color":"red","clickEvent":{"action":"run_command","value":"/trigger mt.click set 21000000"},"hoverEvent":{"action":"show_text","contents":"Remove this shop"}}]
execute if data storage mart:tmp shop.name run tellraw @s ["",{"text":"  "},{"text":"[Remove name]","color":"gray","clickEvent":{"action":"run_command","value":"/trigger mt.click set 22700000"},"hoverEvent":{"action":"show_text","contents":"The stall shows \"Shop #\" and its number again"}}]
