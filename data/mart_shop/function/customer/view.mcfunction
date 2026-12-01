# mart_shop:customer/view - re-opens the buyer view of @s's current shop.

scoreboard players operation $sid mt.tmp = @s mt.ctx_shop
execute unless score $sid mt.tmp matches 1.. run return run function mart:util/stale
scoreboard players set $ok mt.tmp 0
execute store result score $ok mt.tmp run function mart_shop:util/load
execute if score $ok mt.tmp matches 0 run return run function mart:util/stale
function mart_shop:customer/render
