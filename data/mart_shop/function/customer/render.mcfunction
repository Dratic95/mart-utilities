# mart_shop:customer/render - the buyer view of the loaded shop.

data modify storage mart:tmp hd set value {}
data modify storage mart:tmp hd.id set from storage mart:tmp shop.id
data modify storage mart:tmp hd.owner set from storage mart:tmp shop.owner
execute if data storage mart:tmp shop{admin:1b} run function mart_shop:customer/header_admin with storage mart:tmp hd
execute if data storage mart:tmp shop{admin:0b} run function mart_shop:customer/header_player with storage mart:tmp hd
scoreboard players set $owner_view mt.tmp 0
function mart_shop:util/page_render
tellraw @s ["",{"text":"  Tip: hold a coupon in your off-hand while buying to use it.","color":"dark_gray","italic":true}]
scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_shop:util/can_manage
execute if score $ok mt.tmp matches 1 run tellraw @s ["",{"text":"  "},{"text":"[Manage this shop]","color":"gold","clickEvent":{"action":"run_command","value":"/trigger mt.click set 21800001"}}]
