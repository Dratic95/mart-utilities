# mart_shop:owner/sell_held
# -----------------------------------------------------------------------------
# Lists the item in @s's main hand at the nearest stall (within 5 blocks)
# that @s manages. Player shops take the held stack as the first stock;
# admin shops only copy it as a template (their stock is infinite).
# Input: $price. Context: as/at the player.
# -----------------------------------------------------------------------------

execute unless score $price mt.tmp matches 1.. run return run tellraw @s ["",{"nbt":"prefix.shop","storage":"mart:const","interpret":true},{"text":"The price must be at least 1 MB.","color":"red"}]
execute if score $price mt.tmp > #shop.price mt.cfg run return run tellraw @s ["",{"nbt":"prefix.shop","storage":"mart:const","interpret":true},{"text":"The highest allowed price is ","color":"red"},{"score":{"name":"#shop.price","objective":"mt.cfg"},"color":"white"},{"text":" MB.","color":"red"}]
data remove storage mart:tmp held
data modify storage mart:tmp held set from entity @s SelectedItem
execute unless data storage mart:tmp held.id run return run tellraw @s ["",{"nbt":"prefix.shop","storage":"mart:const","interpret":true},{"text":"Hold the item you want to sell in your main hand.","color":"red"}]

# Nearest stall within 5 blocks that this player may manage.
scoreboard players set $sid mt.tmp 0
scoreboard players operation $me mt.tmp = @s mt.id
# Clear stray viewer tags first so only this player gets the list (menu privacy check).
tag @a[tag=mt.viewer] remove mt.viewer
tag @s add mt.viewer
execute as @e[type=interaction,tag=mt.shop,distance=..5,sort=nearest] if score $sid mt.tmp matches 0 if function mart_shop:util/stall_manageable run scoreboard players operation $sid mt.tmp = @s mt.sid
tag @s remove mt.viewer
execute if score $sid mt.tmp matches 0 run return run tellraw @s ["",{"nbt":"prefix.shop","storage":"mart:const","interpret":true},{"text":"Stand within 5 blocks of one of your shop stalls.","color":"red"}]
scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_shop:util/load
execute if score $ok mt.tmp matches 0 run return run function mart:util/stale
execute store result score $ok mt.tmp run function mart_shop:util/can_manage
execute if score $ok mt.tmp matches 0 run return run function mart:util/no_permission

# Room for another item type?
execute store result score $n mt.tmp run data get storage mart:tmp shop.listings
execute if score $n mt.tmp >= #shop.listings mt.cfg run return run tellraw @s ["",{"nbt":"prefix.shop","storage":"mart:const","interpret":true},{"text":"This shop already sells ","color":"red"},{"score":{"name":"#shop.listings","objective":"mt.cfg"},"color":"white"},{"text":" different items (the limit).","color":"red"}]

# Already listed? (exact match, components included)
data modify storage mart:tmp tpl set from storage mart:tmp held
data remove storage mart:tmp tpl.count
function mart_shop:util/find_listing
execute if score $found mt.tmp matches 1.. run return run tellraw @s ["",{"nbt":"prefix.shop","storage":"mart:const","interpret":true},{"text":"That exact item is already listed here. Use Restock in the shop menu instead.","color":"red"}]

function mart_shop:owner/add_listing
scoreboard players operation @s mt.ctx_shop = $sid mt.tmp
# Another shop: no listing or shown price carries over (review fix).
scoreboard players reset @s mt.ctx_item
function mart:player/forget_prices
