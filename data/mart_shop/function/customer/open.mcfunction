# mart_shop:customer/open
# Someone right-clicked stall $sid. Context: as/at that player.

scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_shop:util/load
execute if score $ok mt.tmp matches 0 run function mart_shop:stall/remove
execute if score $ok mt.tmp matches 0 run return run tellraw @s ["",{"nbt":"prefix.shop","storage":"mart:const","interpret":true},{"text":"This stall is no longer in use and has been cleared away.","color":"gray"}]
scoreboard players operation @s mt.ctx_shop = $sid mt.tmp
scoreboard players reset @s mt.ctx_item
function mart:player/forget_prices
scoreboard players set @s mt.page 1
function mart_shop:stall/refresh
function mart_shop:customer/render
