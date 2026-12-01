# mart_area:pass/view
# What a pass for area $aid costs this player, and the buy buttons.

scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_area:util/load
execute if score $ok mt.tmp matches 0 run return run function mart:util/stale
execute unless data storage mart:tmp ar{status:1} run return run function mart:util/stale
scoreboard players operation @s mt.ctx_area = $aid mt.tmp
function mart:player/forget_prices

data modify storage mart:tmp pv set value {}
data modify storage mart:tmp pv.id set from storage mart:tmp ar.id
data modify storage mart:tmp pv.owner set from storage mart:tmp ar.owner
function mart_area:pass/view_head with storage mart:tmp pv

# Current status for this player
execute if function mart_area:util/is_owner run return run tellraw @s ["",{"text":"  This is your area.","color":"green"}]
data modify storage mart:tmp dl set from storage mart:tmp ar.deals
scoreboard players operation $who mt.tmp = @s mt.id
scoreboard players set $dslot mt.tmp 0
function mart_deals:discount/best
execute if score $dtype mt.tmp matches 2 run return run tellraw @s ["",{"text":"  The owner gave you free access. No pass needed.","color":"green"}]
data modify storage mart:tmp args set value {}
execute store result storage mart:tmp args.p int 1 run scoreboard players get @s mt.id
data modify storage mart:tmp me set from storage mart:tmp ar
scoreboard players set $u mt.tmp 0
function mart_area:menu_pass_until with storage mart:tmp args
execute if score $u mt.tmp > #now mt.tmp run function mart_area:pass/view_current

# Prices after this player's discount
scoreboard players set $any mt.tmp 0
execute store result score $price mt.tmp run data get storage mart:tmp ar.prices.h
execute if score $price mt.tmp matches 1.. run function mart_area:pass/view_price {period:1,label:"1 hour"}
execute store result score $price mt.tmp run data get storage mart:tmp ar.prices.d
execute if score $price mt.tmp matches 1.. run function mart_area:pass/view_price {period:2,label:"1 day"}
execute store result score $price mt.tmp run data get storage mart:tmp ar.prices.w
execute if score $price mt.tmp matches 1.. run function mart_area:pass/view_price {period:3,label:"7 days"}
execute if score $any mt.tmp matches 0 run return run tellraw @s ["",{"text":"  The owner isn't selling passes right now.","color":"gray"}]
execute if score $dtype mt.tmp matches 1 run tellraw @s ["",{"text":"  Prices include your personal discount.","color":"green"}]
tellraw @s ["",{"text":"  Tip: hold a coupon in your off-hand while buying to use it. Buying again extends your pass.","color":"dark_gray","italic":true}]
