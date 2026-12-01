# mart_shop:owner/create_at
# -----------------------------------------------------------------------------
# Creates the shop record described by mart:tmp newshop {owner, admin} and
# its stall at the execution position (validated first).
# Shared by player shops and admin shops.
# Context: as the player, positioned at the stall's block centre.
# -----------------------------------------------------------------------------

scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_shop:stall/check_spot
execute if score $ok mt.tmp matches 0 run return 0

execute store result score $sid mt.tmp run data get storage mart_shop:data next_id
scoreboard players operation $next mt.tmp = $sid mt.tmp
scoreboard players add $next mt.tmp 1
execute store result storage mart_shop:data next_id int 1 run scoreboard players get $next mt.tmp

data modify storage mart:tmp shop set value {next_slot:1,next_deal:1,listings:[],deals:[]}
data modify storage mart:tmp shop.owner set from storage mart:tmp newshop.owner
data modify storage mart:tmp shop.admin set from storage mart:tmp newshop.admin
execute store result storage mart:tmp shop.id int 1 run scoreboard players get $sid mt.tmp
execute store result storage mart:tmp shop.x int 1 run scoreboard players get $px mt.tmp
execute store result storage mart:tmp shop.y int 1 run scoreboard players get $py mt.tmp
execute store result storage mart:tmp shop.z int 1 run scoreboard players get $pz mt.tmp
data modify storage mart:tmp shop.dim set from entity @s Dimension
function mart_tp:util/dim_name
data modify storage mart:tmp shop.dn set from storage mart:tmp dn
data modify storage mart_shop:data shops append from storage mart:tmp shop

function mart_shop:stall/spawn
scoreboard players operation @s mt.ctx_shop = $sid mt.tmp
# Another shop: no listing or shown price carries over (review fix).
scoreboard players reset @s mt.ctx_item
function mart:player/forget_prices
playsound minecraft:block.barrel.open player @s ~ ~ ~ 0.8 1
tellraw @s ["",{"nbt":"prefix.shop","storage":"mart:const","interpret":true},{"text":"Shop #","color":"gray"},{"score":{"name":"$sid","objective":"mt.tmp"},"color":"gold"},{"text":" created! Hold an item near it and type ","color":"gray"},{"text":"/trigger shopsell set <price>","color":"yellow","clickEvent":{"action":"suggest_command","value":"/trigger shopsell set "}},{"text":" to start selling.","color":"gray"}]
return 1
